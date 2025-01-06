Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B8067E7719A
	for <grub-devel@archiver.kernel.org>; Mon,  6 Jan 2025 07:07:13 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tUhBv-0001Vf-Ga; Mon, 06 Jan 2025 02:06:23 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1tUhBt-0001VA-Pz
 for grub-devel@gnu.org; Mon, 06 Jan 2025 02:06:21 -0500
Received: from mail-qv1-xf2a.google.com ([2607:f8b0:4864:20::f2a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1tUhBs-0001Yu-Bn
 for grub-devel@gnu.org; Mon, 06 Jan 2025 02:06:21 -0500
Received: by mail-qv1-xf2a.google.com with SMTP id
 6a1803df08f44-6dd5c544813so96671926d6.1
 for <grub-devel@gnu.org>; Sun, 05 Jan 2025 23:06:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1736147178;
 x=1736751978; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=RPHjbi39jxmjNDOrvg6DmkHkefli+v+1RjqP/7HvQ7A=;
 b=bbjDTfj8h8WJB8ticW6QeIqSz6pjF/s5gDHWQar6RWTWQ/juUqYY+CjsUK1woZ04zb
 iT1PiIdyzpJxsi/PER7FIbdycCbxoFBExHI50qHd8FohJnCRaf+PfcGKPCjXZfEzyjyp
 lHS+gikdkZJ1NPAlSk0WfYNgIZ9y71VAL5ydvYGPMeOpS8jWoXGIkLkYrc5V969UiAg8
 3EtLagexb+riWdshYYSAsH/g0Af6qKsH4yuQFTnhL0TL8XKUZUke4Fp67z1UYWf6iyEg
 AHDyNN7AH+NeHWlHTLMwnttT6ivK/rHTb/vB2syAo+lZCV+d/NnYCAVFf6QFftSPJJdp
 WwsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1736147178; x=1736751978;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=RPHjbi39jxmjNDOrvg6DmkHkefli+v+1RjqP/7HvQ7A=;
 b=TV/bAWsWq+1WNepvCTGNWNsF9E4eyT7vmc8/EQ+HG0RJ+3ZI4zjC8wi53i0uSQCJO/
 UpBVNp7nHZmzdCRIhki9v4vycuYUboHLVa6sTIgIrTG70yPKUY/oGQ6wmwHeyebAgca2
 8Y2oa/wtBiwNCsxRnsdqVLzIsX7IK139RhqD8hEoZwqHJPyQ4hRkCGNa1kVCW/Asdpmr
 9Ll5NY9l0NU7p9TaksgFkBRde+mvokK/r6fSJcX8ZXnt2wivapVp8JdLk3YvqHzhxHcJ
 csVic7GuQwYNAH+hO2z10Z5Mac9gWiD1GhIlSVcf+GjQ4up2q2kmcCKOWq823pjucPxc
 0+Mg==
X-Gm-Message-State: AOJu0Yx/c5H/jqEgOLwaodMHIZVkWJ2zvjk8LQ+3srnQZQPLkSCYlMYe
 nAH5NYilpWoQpvNG9jEn0EH5MZxhio9bXFrmr+g/EOna1rynNi7N48XwJ4G2BA9A9FNQZCkvSDo
 =
X-Gm-Gg: ASbGnctJujWs4MGWCDmLl+rDnN2mIPl90i6NLUW+feSEjQguO1F0hz0ZTwhRgprkOrK
 7btFl63f5LV5RF1ocvrCFGhuIoSzxrl/G6AE3qFocuws0J4WJaBnzaIA2IXwk1EJBKGJAgA0Unh
 PNTGYTAEPSlhy490dmr9dH1Kl0C1mgRARgJIlVU1YYZPXT4SyHp/rZKrH1L3joLkWVkytstExR0
 nlaenX4ZMUYhGEKEno6PpKUPcsk3rU5PgiExDOsechNtUWzu4TEWh+VBIheLpyV8Mtka93Mk00a
 lg==
X-Google-Smtp-Source: AGHT+IGBvdOcK0MmGo3GFxsTJAMD/OlcX7erf/MUAADF0uWnT2xdSgLfGzrcUaYeGwP+TX5VTXqhpA==
X-Received: by 2002:ad4:5c61:0:b0:6d8:7eb9:9bd7 with SMTP id
 6a1803df08f44-6dd233b7865mr824002276d6.43.1736147178644; 
 Sun, 05 Jan 2025 23:06:18 -0800 (PST)
Received: from localhost.localdomain ([199.58.83.12])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-6dd180ea960sm167856976d6.12.2025.01.05.23.06.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 05 Jan 2025 23:06:17 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <dkiper@net-space.pl>
Cc: Vladimir Serbinenko <phcoder@gmail.com>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH v4 6/6] commands/ls: Add directory header for dir args
Date: Mon,  6 Jan 2025 01:02:44 -0600
Message-Id: <0ebbfd3b0e15827ae94326373445e21fc2fdc494.1736132547.git.development@efficientek.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1736132547.git.development@efficientek.com>
References: <cover.1736132547.git.development@efficientek.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::f2a;
 envelope-from=development@efficientek.com; helo=mail-qv1-xf2a.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

TGlrZSB0aGUgR05VIGxzLCBmaXJzdCBwcmludCBhIGxpbmUgd2l0aCB0aGUgZGlyZWN0b3J5IHBh
dGggYmVmb3JlIHByaW50aW5nCmZpbGVzIGluIHRoZSBkaXJlY3RvcnksIHdoaWNoIHdpbGwgbm90
IGhhdmUgYSBkaXJlY3RvcnkgY29tcG9uZW50LCBidXQgb25seQppZiB0aGVyZSBpcyBtb3JlIHRo
YW4gb25lIGFyZ3VtZW50LgoKU2lnbmVkLW9mZi1ieTogR2xlbm4gV2FzaGJ1cm4gPGRldmVsb3Bt
ZW50QGVmZmljaWVudGVrLmNvbT4KLS0tCiBncnViLWNvcmUvY29tbWFuZHMvbHMuYyB8IDE3ICsr
KysrKysrKysrKystLS0tCiAxIGZpbGUgY2hhbmdlZCwgMTMgaW5zZXJ0aW9ucygrKSwgNCBkZWxl
dGlvbnMoLSkKCmRpZmYgLS1naXQgYS9ncnViLWNvcmUvY29tbWFuZHMvbHMuYyBiL2dydWItY29y
ZS9jb21tYW5kcy9scy5jCmluZGV4IDM4NGQzZTNjZWRlOC4uY2UxMjhkMGM4NGE2IDEwMDY0NAot
LS0gYS9ncnViLWNvcmUvY29tbWFuZHMvbHMuYworKysgYi9ncnViLWNvcmUvY29tbWFuZHMvbHMu
YwpAQCAtOTEsNiArOTEsNyBAQCBzdHJ1Y3QgZ3J1Yl9sc19saXN0X2ZpbGVzX2N0eAogICBpbnQg
YWxsOwogICBpbnQgaHVtYW47CiAgIGludCBsb25nbGlzdDsKKyAgaW50IHByaW50X2RpcmhkcjsK
IH07CiAKIC8qIEhlbHBlciBmb3IgZ3J1Yl9sc19saXN0X2ZpbGVzLiAgKi8KQEAgLTEwNyw2ICsx
MDgsMTIgQEAgcHJpbnRfZmlsZSAoY29uc3QgY2hhciAqZmlsZW5hbWUsIGNvbnN0IHN0cnVjdCBn
cnViX2Rpcmhvb2tfaW5mbyAqaW5mbywKICAgaWYgKChjdHgtPmZpbGVuYW1lICE9IE5VTEwpICYm
IChncnViX3N0cmNtcCAoZmlsZW5hbWUsIGN0eC0+ZmlsZW5hbWUpICE9IDApKQogICAgIHJldHVy
biAwOwogCisgIGlmIChjdHgtPnByaW50X2RpcmhkcikKKyAgICB7CisgICAgICBncnViX3ByaW50
ZiAoIiVzOlxuIiwgY3R4LT5kaXJuYW1lKTsKKyAgICAgIGN0eC0+cHJpbnRfZGlyaGRyID0gMDsK
KyAgICB9CisKICAgaWYgKCEgY3R4LT5sb25nbGlzdCkKICAgICB7CiAgICAgICBpZiAoY3R4LT5m
aWxlbmFtZSAhPSBOVUxMKQpAQCAtMTczLDcgKzE4MCw3IEBAIHByaW50X2ZpbGUgKGNvbnN0IGNo
YXIgKmZpbGVuYW1lLCBjb25zdCBzdHJ1Y3QgZ3J1Yl9kaXJob29rX2luZm8gKmluZm8sCiB9CiAK
IHN0YXRpYyBncnViX2Vycl90Ci1ncnViX2xzX2xpc3RfZmlsZXMgKGNoYXIgKmRpcm5hbWUsIGlu
dCBsb25nbGlzdCwgaW50IGFsbCwgaW50IGh1bWFuKQorZ3J1Yl9sc19saXN0X2ZpbGVzIChjaGFy
ICpkaXJuYW1lLCBpbnQgbG9uZ2xpc3QsIGludCBhbGwsIGludCBodW1hbiwgaW50IGRpcmhkcikK
IHsKICAgY2hhciAqZGV2aWNlX25hbWU7CiAgIGdydWJfZnNfdCBmczsKQEAgLTIyMSw3ICsyMjgs
OCBAQCBncnViX2xzX2xpc3RfZmlsZXMgKGNoYXIgKmRpcm5hbWUsIGludCBsb25nbGlzdCwgaW50
IGFsbCwgaW50IGh1bWFuKQogCS5maWxlbmFtZSA9IE5VTEwsCiAJLmFsbCA9IGFsbCwKIAkuaHVt
YW4gPSBodW1hbiwKLQkubG9uZ2xpc3QgPSBsb25nbGlzdAorCS5sb25nbGlzdCA9IGxvbmdsaXN0
LAorCS5wcmludF9kaXJoZHIgPSBkaXJoZHIKICAgICAgIH07CiAKICAgICAgIChmcy0+ZnNfZGly
KSAoZGV2LCBwYXRoLCBwcmludF9maWxlLCAmY3R4KTsKQEAgLTIzNiw2ICsyNDQsNyBAQCBncnVi
X2xzX2xpc3RfZmlsZXMgKGNoYXIgKmRpcm5hbWUsIGludCBsb25nbGlzdCwgaW50IGFsbCwgaW50
IGh1bWFuKQogCSAgZ3J1Yl9lcnJubyA9IEdSVUJfRVJSX05PTkU7CiAKIAkgIC8qIFBBVEggbWln
aHQgYmUgYSByZWd1bGFyIGZpbGUuICAqLworCSAgY3R4LnByaW50X2RpcmhkciA9IDA7CiAJICBj
dHguZmlsZW5hbWUgPSBncnViX3N0cnJjaHIgKGRpcm5hbWUsICcvJykgKyAxOwogCSAgY3R4LmRp
cm5hbWUgPSBncnViX3N0cm5kdXAgKGRpcm5hbWUsIGN0eC5maWxlbmFtZSAtIGRpcm5hbWUpOwog
CSAgaWYgKGN0eC5kaXJuYW1lID09IE5VTEwpCkBAIC0yNzEsOCArMjgwLDggQEAgZ3J1Yl9jbWRf
bHMgKGdydWJfZXh0Y21kX2NvbnRleHRfdCBjdHh0LCBpbnQgYXJnYywgY2hhciAqKmFyZ3MpCiAg
ICAgZ3J1Yl9sc19saXN0X2RldmljZXMgKHN0YXRlWzBdLnNldCk7CiAgIGVsc2UKICAgICBmb3Ig
KGkgPSAwOyBpIDwgYXJnYzsgaSsrKQotICAgICAgZ3J1Yl9sc19saXN0X2ZpbGVzIChhcmdzW2ld
LCBzdGF0ZVswXS5zZXQsIHN0YXRlWzJdLnNldCwKLQkJCSAgc3RhdGVbMV0uc2V0KTsKKyAgICAg
IGdydWJfbHNfbGlzdF9maWxlcyAoYXJnc1tpXSwgc3RhdGVbMF0uc2V0LCBzdGF0ZVsyXS5zZXQs
IHN0YXRlWzFdLnNldCwKKwkJCSAgYXJnYyA+IDEpOwogCiAgIHJldHVybiBHUlVCX0VSUl9OT05F
OwogfQotLSAKMi4zNC4xCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBz
Oi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
