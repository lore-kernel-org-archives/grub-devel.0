Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 2A828C2BB85
	for <grub-devel@archiver.kernel.org>; Thu, 20 Jun 2024 20:06:05 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sKO2Y-0000ks-AI; Thu, 20 Jun 2024 16:05:50 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <scdbackup@gmx.net>) id 1sKO2T-0000kS-T8
 for grub-devel@gnu.org; Thu, 20 Jun 2024 16:05:46 -0400
Received: from mout.gmx.net ([212.227.15.15])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <scdbackup@gmx.net>) id 1sKO2S-0002wX-0v
 for grub-devel@gnu.org; Thu, 20 Jun 2024 16:05:45 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.net;
 s=s31663417; t=1718913939; x=1719518739; i=scdbackup@gmx.net;
 bh=5hXbuVYgvpOQHkoJiBJZ6PsM+55dpf89qMgG2JZrPNQ=;
 h=X-UI-Sender-Class:From:To:Cc:Subject:Date:Message-Id:In-Reply-To:
 References:MIME-Version:Content-Transfer-Encoding:cc:
 content-transfer-encoding:content-type:date:from:message-id:
 mime-version:reply-to:subject:to;
 b=ZdhyniSfmO77AOXAzZUTqv4H3UzdgfbU1Di+sPUp1pzxxee0MGPveitxTs28G87C
 VpHvoZm6e9QjzhlKkDoU9xycsQvwMCoA8Ur59BSr3cttimCutufOlhP6dKXoMv1Hk
 7I95L/SSuT8+bU98asrK4cvWjEfvQ2EM7ZH/zAzmEqVP/jvAHvmydUee9a5z6dWAe
 J+a2MKBlJCbPB8gml9yiMDLAIBDv4DSlZvMwkmf60QuaVRQCZ+a/sF4lLp55TEEtN
 s8k7x2IWG6wHycwEe7bFtghwT9o/yapZLP6hmDX8m0b6DfcrTLHbbtwbERgrEkd7Q
 iKWGcYNPmrKgnnxA8g==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from ts7.local ([84.179.232.55]) by mail.gmx.net (mrgmx005
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1M3lY1-1sLCz20zGl-00FieR; Thu, 20
 Jun 2024 22:05:39 +0200
To: grub-devel@gnu.org
Subject: [PATCH 1/2] grub-fstest: Show error message if command causes
 grub_errno
Date: Thu, 20 Jun 2024 22:05:03 +0200
Message-Id: <20240620200504.466683-2-scdbackup@gmx.net>
X-Mailer: git-send-email 2.39.2
In-Reply-To: <20240620200504.466683-1-scdbackup@gmx.net>
References: <20240620200504.466683-1-scdbackup@gmx.net>
MIME-Version: 1.0
X-Provags-ID: V03:K1:JoVJ70RYYhxPtYWRhqpdHv9lXDdGYZpzjU3TmHOIUH4Q1DYrQ/A
 8YZLJuiXG0M4gpqD3j/BnM4jyOv7Vcn3dwp1CllvsI7pyTYhj5UJ7DfQ7sL8uLXZhwT9OtM
 s6fSk9LZbaUKsFCrnn1ms+aHaIRIoNTPZwIuO4CsM35o4YUCuc+4aXy1UnJky3CiJvhKmF0
 1XJZLA9KxfvRTzwiFQvjQ==
UI-OutboundReport: notjunk:1;M01:P0:UadlolMp1nY=;C7zAGSRbjcG82aQQpea+2W/dwE2
 GH+AnrCV9n2vmy9ZDwaK71f1aeX8avDV/RTHYzAus7chZIqwGAmC9f4viVqoe2MrSl7mPrpBk
 4an2zawkgqBkL/UYnEbjYx1gmNRPbhRh8JHYUek+xtLm6X1dh+Fohsiq2aRyXg6hQuEQQdpUq
 pRG6cAcoM05CBGSCizDfzOmTzx1yy82IKYhrdvqDJLXjx4KtY1BKkCSo4zqhS7NxT0T/pvXhG
 h+knLO7PtCp/py+5BjQAiYUHx7gGNNOE0ULX0WGt1214ayrkp17O68b4ntvU5MHkcuNrLcInR
 6WXVkTeoVG5Ctu3/uA6OMhUkAy0z9ta5Ggu/Gxx3ByouMS3ew9njrQlNH3qD9sLBQVmghVvFe
 QQ66kKQ2Si02Xalqq1dh7kBEdUY+Q1NztII2M8/QHZwg85cIK8BBWndBhrKRJdOPbNYBglzmZ
 OczGW4S91E1K6IOa7OR3aa48nobN+4HYNREyXTOXgCfcPzmZppMIf3opGtqyO/PyZG5IVREEN
 J6rAy29UfPzNKXGqwnmcQYhm1vYUjBAe7gGdQ0D55P51gW+4M/XoBBsMF+xLS6jhRLJt4S1gs
 Tx9aKVqgdWI9BBm3Vvyc1QK8GlIiC5lcNARSTWurD2LJTYbfUy8vmplinyvJQO8RtdKVhRzco
 RAjWFyRoMiJ8+tnAyULnHbgFZ6W0+xMWeGjJX0HMh5r+GTe2xK4o7++mnoby1SSQ7kgDrltOZ
 zsHpfQOf6zkt9t0y9Q41ox7wQuJre7Peh5FWKw1ZhvbY2PHwFewIFaBcpkZzyS24WXld0SCVp
 YpTkrYgrDp++24CAHwI6CuCy5HkI6eRfKNx/dq4c2tP3A=
Received-SPF: pass client-ip=212.227.15.15; envelope-from=scdbackup@gmx.net;
 helo=mout.gmx.net
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
From: Thomas Schmitt via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Thomas Schmitt <scdbackup@gmx.net>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

Q2hlY2sgZ3J1Yl9lcnJubyBhZnRlciBhIGNvbW1hbmQgd2FzIHBlcmZvcm1lZC4gSWYgbm90IEdS
VUJfRVJSX05PTkUgdGhlbgpwcmludCBncnViX2Vycm5vIGFuZCBncnViX2Vycm1zZy4gQ291bnQg
dGhlIGVycm9ycyBhbmQgZXhpdCAxIHdpdGggYQptZXNzYWdlIGlmIHRoZSBjb3VudCBpcyBsYXJn
ZXIgdGhhbiB6ZXJvIHdoZW4gZnVuY3Rpb24gZnNfdGVzdCgpIGVuZHMuClRoZSBudW1iZXIgb2Yg
cHJpbnRlZCBtZXNzYWdlcyBpcyByZXN0cmljdGVkIHRvIDMuCgpJbnRyb2R1Y2UgYSBuZXcgb3B0
aW9uIC1FIHdoaWNoIHJlLWVuYWJsZXMgdGhlIG9sZCBiZWhhdmlvciB3aGljaCBkaWQKbm90IHNo
b3cgZ3J1Yl9lcnJtc2cgYW5kIGRpZCBub3QgZXhpdCB3aXRoIG5vbi16ZXJvIHZhbHVlIGlmIGdy
dWJfZXJybm8Kd2FzIGZvdW5kIG5vdCBiZWluZyBHUlVCX0VSUl9OT05FLgoKU2lnbmVkLW9mZi1i
eTogVGhvbWFzIFNjaG1pdHQgPHNjZGJhY2t1cEBnbXgubmV0PgotLS0KIHV0aWwvZ3J1Yi1mc3Rl
c3QuYyB8IDMwICsrKysrKysrKysrKysrKysrKysrKysrKysrKysrLQogMSBmaWxlIGNoYW5nZWQs
IDI5IGluc2VydGlvbnMoKyksIDEgZGVsZXRpb24oLSkKCmRpZmYgLS1naXQgYS91dGlsL2dydWIt
ZnN0ZXN0LmMgYi91dGlsL2dydWItZnN0ZXN0LmMKaW5kZXggN2ZmOTAzN2I4Li4xNDViNDBhMGUg
MTAwNjQ0Ci0tLSBhL3V0aWwvZ3J1Yi1mc3Rlc3QuYworKysgYi91dGlsL2dydWItZnN0ZXN0LmMK
QEAgLTQ3LDE2ICs0NywzMyBAQAogI3ByYWdtYSBHQ0MgZGlhZ25vc3RpYyBlcnJvciAiLVdtaXNz
aW5nLXByb3RvdHlwZXMiCiAjcHJhZ21hIEdDQyBkaWFnbm9zdGljIGVycm9yICItV21pc3Npbmct
ZGVjbGFyYXRpb25zIgoKK3N0YXRpYyBpbnQgZXhlY3V0ZV9lcnJvcl9jb3VudCA9IDA7CitzdGF0
aWMgaW50IG5vX2NtZF9lcnJvciA9IDA7CisKIHN0YXRpYyBncnViX2Vycl90CiBleGVjdXRlX2Nv
bW1hbmQgKGNvbnN0IGNoYXIgKm5hbWUsIGludCBuLCBjaGFyICoqYXJncykKIHsKICAgZ3J1Yl9j
b21tYW5kX3QgY21kOworICBncnViX2Vycl90IHJldDsKCiAgIGNtZCA9IGdydWJfY29tbWFuZF9m
aW5kIChuYW1lKTsKICAgaWYgKCEgY21kKQogICAgIGdydWJfdXRpbF9lcnJvciAoXygiY2FuJ3Qg
ZmluZCBjb21tYW5kIGAlcyciKSwgbmFtZSk7CgotICByZXR1cm4gKGNtZC0+ZnVuYykgKGNtZCwg
biwgYXJncyk7CisgIHJldCA9IChjbWQtPmZ1bmMpIChjbWQsIG4sIGFyZ3MpOworICBpZiAoZ3J1
Yl9lcnJubyAhPSBHUlVCX0VSUl9OT05FICYmICFub19jbWRfZXJyb3IpCisgICAgeworICAgICAg
ZXhlY3V0ZV9lcnJvcl9jb3VudCsrOworICAgICAgaWYgKGV4ZWN1dGVfZXJyb3JfY291bnQgPD0g
MykKKwlncnViX2Vycl9wcmludGYgKF8oIiVzIDogR1JVQiBlcnJvciAlZCB3aXRoIG1lc3NhZ2Ug
JyVzJ1xuIiksCisJCQkgbmFtZSwgKGludCkgZ3J1Yl9lcnJubywgZ3J1Yl9lcnJtc2cpOworICAg
ICAgZWxzZSBpZiAoZXhlY3V0ZV9lcnJvcl9jb3VudCA9PSA0KQorCWdydWJfZXJyX3ByaW50ZiAo
XygiJXMgOiBtb3JlIEdSVUIgZXJyb3JzIGVuY291bnRlcmVkIGJ1dCBub3Qgc2hvd25cbiIpLAor
CQkJIG5hbWUpOworICAgICAgZ3J1Yl9lcnJubyA9IEdSVUJfRVJSX05PTkU7CisgICAgICBncnVi
X2Vycm1zZ1swXSA9IDA7CisgICAgfQorICByZXR1cm4gcmV0OwogfQoKIGVudW0gewpAQCAtNTEw
LDYgKzUyNywxMiBAQCBmc3Rlc3QgKGludCBuKQogICAgICAgZ3J1Yl9mcmVlIChsb29wX25hbWUp
OwogICAgICAgZ3J1Yl9mcmVlIChhcmd2WzBdKTsKICAgICB9CisKKyAgaWYgKGV4ZWN1dGVfZXJy
b3JfY291bnQgPT0gMSkKKyAgICBncnViX3V0aWxfZXJyb3IgKF8oImVuY291bnRlcmVkIDEgZXJy
b3IgZHVyaW5nIGNvbW1hbmQgZXhlY3V0aW9uIikpOworICBlbHNlIGlmIChleGVjdXRlX2Vycm9y
X2NvdW50ID4gMCkKKyAgICBncnViX3V0aWxfZXJyb3IgKF8oImVuY291bnRlcmVkICVkIGVycm9y
cyBkdXJpbmcgY29tbWFuZCBleGVjdXRpb24iKSwKKwkJICAgICBleGVjdXRlX2Vycm9yX2NvdW50
KTsKIH0KCiBzdGF0aWMgc3RydWN0IGFyZ3Bfb3B0aW9uIG9wdGlvbnNbXSA9IHsKQEAgLTUzNSw2
ICs1NTgsNyBAQCBzdGF0aWMgc3RydWN0IGFyZ3Bfb3B0aW9uIG9wdGlvbnNbXSA9IHsKICAgIE5f
KCJGSUxFfHByb21wdCIpLCAwLCBOXygiTG9hZCB6ZnMgY3J5cHRvIGtleS4iKSwgICAgICAgICAg
ICAgICAgIDJ9LAogICB7InZlcmJvc2UiLCAgICd2JywgTlVMTCwgMCwgTl8oInByaW50IHZlcmJv
c2UgbWVzc2FnZXMuIiksIDJ9LAogICB7InVuY29tcHJlc3MiLCAndScsIE5VTEwsIDAsIE5fKCJV
bmNvbXByZXNzIGRhdGEuIiksIDJ9LAorICB7Im5vLWNtZC1lcnJvciIsICdFJywgTlVMTCwgMCwg
Tl8oIklnbm9yZSBlcnJvcnMgb2YgY29tbWFuZCBleGVjdXRpb24uIiksIDJ9LAogICB7MCwgMCwg
MCwgMCwgMCwgMH0KIH07CgpAQCAtNjM4LDYgKzY2MiwxMCBAQCBhcmdwX3BhcnNlciAoaW50IGtl
eSwgY2hhciAqYXJnLCBzdHJ1Y3QgYXJncF9zdGF0ZSAqc3RhdGUpCiAgICAgICB1bmNvbXByZXNz
ID0gMTsKICAgICAgIHJldHVybiAwOwoKKyAgICBjYXNlICdFJzoKKyAgICAgIG5vX2NtZF9lcnJv
ciA9IDE7CisgICAgICByZXR1cm4gMDsKKwogICAgIGNhc2UgQVJHUF9LRVlfRU5EOgogICAgICAg
aWYgKGFyZ3NfY291bnQgPCBudW1fZGlza3MpCiAJewotLQoyLjM5LjIKCgpfX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlz
dApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGlu
Zm8vZ3J1Yi1kZXZlbAo=
