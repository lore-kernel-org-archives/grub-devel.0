Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id D2331105A591
	for <grub-devel@archiver.kernel.org>; Thu, 12 Mar 2026 12:59:39 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1w0fcX-0001M8-74; Thu, 12 Mar 2026 08:58:33 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <me@ziyao.cc>) id 1w0cES-00008P-Iz
 for grub-devel@gnu.org; Thu, 12 Mar 2026 05:21:28 -0400
Received: from sender4-op-o16.zoho.com ([136.143.188.16])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <me@ziyao.cc>) id 1w0cEP-0002t0-QL
 for grub-devel@gnu.org; Thu, 12 Mar 2026 05:21:28 -0400
ARC-Seal: i=1; a=rsa-sha256; t=1773307277; cv=none; 
 d=zohomail.com; s=zohoarc; 
 b=DHQr6Xtk6JZM+pIEc2STbwVO7DsS/QxSQRV7O+KP6jW7JD3A7kBqa32Stnoz05QCyLzjIUcQm+eXpbGtCH+q7zWeBhZdFT68wMaholbgYkig2ctn6PAIPfJ6mF6JdjrynNNbhg1EvUHncFuqygdY+2BqtUCjK6O0Pcb9/KouTA8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com;
 s=zohoarc; t=1773307277;
 h=Content-Type:Content-Transfer-Encoding:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:References:Subject:Subject:To:To:Message-Id:Reply-To:Cc;
 bh=bGVonG5VGlyyWf5jQVGD6CFfZEFxxLsSEhmREt2Jeno=; 
 b=HfYPzoWr05UrfLlVml3H1dnK2pF5gQHDPk9pyTe3RDbMzWdlfqBaHNlAkQcyT0JagC5/7Jl55HSzUSS+Cad3tQ9Sv8CxB/VgSVNLQFN8ooZKu7HFjQA/sUGzoxKu4Gxdpd8f53UyuTorG4KgbMOtNvHpWRcMPHBOw4VnAOSwWfY=
ARC-Authentication-Results: i=1; mx.zohomail.com; dkim=pass  header.i=ziyao.cc;
 spf=pass  smtp.mailfrom=me@ziyao.cc;
 dmarc=pass header.from=<me@ziyao.cc>
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; t=1773307277; 
 s=zmail; d=ziyao.cc; i=me@ziyao.cc;
 h=Date:Date:From:From:To:To:Subject:Subject:Message-ID:References:MIME-Version:Content-Type:Content-Transfer-Encoding:In-Reply-To:Message-Id:Reply-To:Cc;
 bh=bGVonG5VGlyyWf5jQVGD6CFfZEFxxLsSEhmREt2Jeno=;
 b=Sheug2+telODp0/2vamyz81WhdibvQGbJKz8rxHj4/3YC18EySY+dPenZdsaCZXG
 +MoXHRQTOTq93FNJbeDGLqFOQ+liYUtfW449vY4cWsROG2bG1Jl1MEw+t7zrCRM3wHZ
 zAhqxMtUsA6u3IABJPsy1DLKFNqoLizrZBFsz6uU=
Received: by mx.zohomail.com with SMTPS id 177330727445471.18689704723317;
 Thu, 12 Mar 2026 02:21:14 -0700 (PDT)
Date: Thu, 12 Mar 2026 09:21:06 +0000
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [question] CLion's autocorrect draws the GNU logo, is this a
 coincidence?
Message-ID: <abKFgjdG4WeAV2vM@pie>
References: <CAKtYDeMCPubPZ9NbfChj5BooNq0xA=Q4xSxAerhEVN5uEZ_sfg@mail.gmail.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <CAKtYDeMCPubPZ9NbfChj5BooNq0xA=Q4xSxAerhEVN5uEZ_sfg@mail.gmail.com>
X-ZohoMailClient: External
Received-SPF: pass client-ip=136.143.188.16; envelope-from=me@ziyao.cc;
 helo=sender4-op-o16.zoho.com
X-Spam_score_int: 6
X-Spam_score: 0.6
X-Spam_bar: /
X-Spam_report: (0.6 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1, DKIM_VALID=-0.1,
 DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_NONE=-0.0001,
 RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.819, RCVD_IN_VALIDITY_SAFE_BLOCKED=0.903,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 URI_DOTEDU=1 autolearn=no autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Thu, 12 Mar 2026 08:58:30 -0400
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
From: Yao Zi via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Yao Zi <me@ziyao.cc>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gV2VkLCBNYXIgMTEsIDIwMjYgYXQgMTE6Mzc6MzZQTSArMDMwMCwgQmFyZGlhIFJvc2hhbiBQ
YWpvdWggd3JvdGU6Cj4gSSB3YXMgb3BlbmluZyByYW5kb20gZ3J1YiBmaWxlcyBvdXQgb2YgY3Vy
aW9zaXR5IGluIENMaW9uIGFuZCBjYW1lIGFjcm9zcyBhCj4gZmlsZSBuYW1lZCBncnViLmNocnAu
aW4gLiBUaGUgZmlsZSBpcyBmdWxsIG9mIGhleCBhbmQKCkl0IGlzbid0IGZ1bGx5IGhleCwgaXQn
cyBpbiBTR01MIGZvcm1hdCwgYW5kIHlvdSBjb3VsZCBzZWUgdGFncyBsaWtlCjxDSFJQLUJPT1Q+
IGFuZCA8Q09NUEFUSUJMRT4uIFRoaXMgaXMgdGhlIGJvb3RpbmZvIGZpbGUgZGVmaW5lZCBieQpQ
b3dlclBDIE1pY3JvcHJvY2Vzc29yIENvbW1vbiBIYXJkd2FyZSBSZWZlcmVuY2UgUGxhdGZvcm0g
KENIUlApIFN5c3RlbQpCaW5kaW5nIHRvIElFRUUgU3RkIDEyNzXigJExOTk0WzFdLCBwcm92aWRp
bmcgYm9vdCBvcHRpb25zIGluZm9ybWF0aW9uIGZvcgp0aGUgZmlybXdhcmUuCgo+IENMaW9ucyBh
dXRvY29ycmVjdAo+IGhpZ2hsaWdodHMgZ3JlZW4gdW5kZXIgdGhlIGhleCBpbiBhIHdheSB0aGF0
IGl0IGxvb2tzIGxpa2UgdGhlIEdOVSBsb2dvLiBJCj4gd2FzIHdvbmRlcmluZyBpZiB0aGlzIHdh
cyBhIGNvaW5jaWRlbmNlIG9yIGFuIGVhc3RlciBlZ2cuIFNvcnJ5IGZvciB3YXN0aW5nCj4geW91
ciB0aW1lIHdpdGggdGhpcyBzaWxseSBxdWVzdGlvbi4KClRoZSBoZXggaXMgZW5jbG9zZWQgYnkg
T1MtQkFER0UtSUNPTlMgdGFnLiBUaG91Z2ggaXNuJ3QgZGVmaW5lZCBpbiB0aGUKQ0hSUCBzcGVj
aWZpY2F0aW9uLCB0aGlzIHNlZW1zIHRvIGJlIGFuIEFwcGxlIGV4dGVuc2lvbiAoc2luY2UgaXQn
cyB1c2VkCmJ5IEFwcGxlJ3MgQm9vdFgsIHRvb1syXSkgZm9yIHNwZWNpZnlpbmcgaWNvbnMgZm9y
IGJvb3Qgb3B0aW9ucy4gU28gSQpkb24ndCB0aGluayB0aGlzIGlzIGEgY29pbmNpZGVuY2UuCgpS
ZWdhcmRzLApZYW8gWmkKClsxXTogaHR0cHM6Ly9zdHVmZi5taXQuZWR1L2Fmcy9zaXBiL2NvbnRy
aWIvZG9jL3NwZWNzL3Byb3RvY29sL2NocnAvY2hycDFfN2EucGRbMl06IGh0dHBzOi8vZ2l0aHVi
LmNvbS9hcHBsZS1vc3MtZGlzdHJpYnV0aW9ucy9Cb290WC9ibG9iLzgxNDExNGU2YTZjZjEwZGZh
NTEyYzUyMGY1YTFjMWZiOWM1OGE0MzIvYm9vdHgudHByb2ovYm9vdGluZm8uaGRyI0w4CgpfX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1h
aWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxt
YW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
