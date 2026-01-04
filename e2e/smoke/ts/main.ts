import type { Construct } from "constructs";
import { App, Chart, type ChartProps } from "cdk8s";
import { Deployment } from "cdk8s-plus-28";
import isOdd from "is-odd";
import { deploymentName } from "./local-lib";

export class ExampleChart extends Chart {
	constructor(scope: Construct, id: string, props: ChartProps = {}) {
		super(scope, id, props);

		new Deployment(this, deploymentName, {
			replicas: isOdd(3) ? 1 : 2,
			containers: [
				{
					name: "redis",
					image: "redis:latest",
				},
			],
		});
	}
}

const app = new App({
	outputFileExtension: ".yaml"
});

new ExampleChart(app, "a");
new ExampleChart(app, "b");

app.synth();
