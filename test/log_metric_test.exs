defmodule ExAliyunSls.LogMetricTest do
  use ExUnit.Case

  alias ExAliyunSls.LogMetric

  test "formats labels in alphabetical key order" do
    labels = [
      {"controller_pod", "nginx-ingress-controller-589877c6b7-hw9cj"},
      {"app", "ingress-nginx"},
      {"controller_namespace", "kube-system"},
      {"controller_class", "nginx"}
    ]

    assert LogMetric.format_labels(labels) ==
             "app#$#ingress-nginx|controller_class#$#nginx|" <>
               "controller_namespace#$#kube-system|" <>
               "controller_pod#$#nginx-ingress-controller-589877c6b7-hw9cj"
  end
end
