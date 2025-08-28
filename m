Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id BC4FEC8303F
	for <grub-devel@archiver.kernel.org>; Thu, 28 Aug 2025 17:55:36 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1urgDD-0003yW-Fc; Thu, 28 Aug 2025 13:14:59 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1urg9U-0001tc-3h
 for grub-devel@gnu.org; Thu, 28 Aug 2025 13:11:08 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1urg9N-0000DK-HE
 for grub-devel@gnu.org; Thu, 28 Aug 2025 13:11:07 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:34822 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2274435AblH1RKz (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 28 Aug 2025 19:10:55 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 28 Aug 2025 19:10:53 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
Cc: grub-devel@gnu.org, dja@axtens.net, jan.setjeeilers@oracle.com,
 julian.klode@canonical.com, mate.kukri@canonical.com,
 pjones@redhat.com, msuchanek@suse.com, mlewando@redhat.com,
 stefanb@linux.ibm.com, avnish@linux.ibm.com, nayna@linux.ibm.com,
 ssrish@linux.ibm.com, sridharm@linux.ibm.com,
 Javier Martinez Canillas <javierm@redhat.com>,
 Daniel Kiper <daniel.kiper@oracle.com>
Subject: Re: [PATCH v9 08/21] appended signatures: Parse X.509 certificates
Message-ID: <20250828171053.e4rws23pwgqh7hte@tomti.i.net-space.pl>
References: <20250825110843.82675-1-sudhakar@linux.ibm.com>
 <20250825110843.82675-9-sudhakar@linux.ibm.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20250825110843.82675-9-sudhakar@linux.ibm.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9,
 RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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

T24gTW9uLCBBdWcgMjUsIDIwMjUgYXQgMDQ6Mzg6MzBQTSArMDUzMCwgU3VkaGFrYXIgS3VwcHVz
YW15IHdyb3RlOgo+IFRoaXMgY29kZSBhbGxvd3MgdXMgdG8gcGFyc2U6Cj4KPiAgLSBYLjUwOSBj
ZXJ0aWZpY2F0ZXM6IGF0IGxlYXN0IGVub3VnaCB0byB2ZXJpZnkgdGhlIHNpZ25hdHVyZXMgb24g
dGhlCj4gICAgUEtDUyM3IG1lc3NhZ2VzLiBXZSBleHBlY3QgdGhhdCB0aGUgY2VydGlmaWNhdGVz
IGVtYmVkZGVkIGluIEdSVUIgd2lsbAo+ICAgIGJlIGxlYWYgY2VydGlmaWNhdGVzLCBub3QgQ0Eg
Y2VydGlmaWNhdGVzLiBUaGUgcGFyc2VyIGVuZm9yY2VzIHRoaXMuCj4KPiAgLSBYLjUwOSBjZXJ0
aWZpY2F0ZXMgc3VwcG9ydCB0aGUgRXh0ZW5kZWQgS2V5IFVzYWdlIGV4dGVuc2lvbiBhbmQgaGFu
ZGxlCj4gICAgaXQgYnkgdmVyaWZ5aW5nIHRoYXQgdGhlIGNlcnRpZmljYXRlIGhhcyBhIENvZGUg
U2lnbmluZyB1c2FnZS4KPgo+IFNpZ25lZC1vZmYtYnk6IEphdmllciBNYXJ0aW5leiBDYW5pbGxh
cyA8amF2aWVybUByZWRoYXQuY29tPiAjIEVLVSBzdXBwb3J0Cj4gUmVwb3J0ZWQtYnk6IE1pY2hh
bCBTdWNoYW5layA8bXN1Y2hhbmVrQHN1c2UuY29tPiAjIGtleSB1c2FnZSBpc3N1ZQo+IFNpZ25l
ZC1vZmYtYnk6IERhbmllbCBBeHRlbnMgPGRqYUBheHRlbnMubmV0Pgo+IFNpZ25lZC1vZmYtYnk6
IFN1ZGhha2FyIEt1cHB1c2FteSA8c3VkaGFrYXJAbGludXguaWJtLmNvbT4KPiBSZXZpZXdlZC1i
eTogU3RlZmFuIEJlcmdlciA8c3RlZmFuYkBsaW51eC5pYm0uY29tPgo+IFJldmlld2VkLWJ5OiBB
dm5pc2ggQ2hvdWhhbiA8YXZuaXNoQGxpbnV4LmlibS5jb20+Cj4gUmV2aWV3ZWQtYnk6IERhbmll
bCBLaXBlciA8ZGFuaWVsLmtpcGVyQG9yYWNsZS5jb20+Cj4gLS0tCj4gIGdydWItY29yZS9jb21t
YW5kcy9hcHBlbmRlZHNpZy9hcHBlbmRlZHNpZy5oIHwgIDM4ICsKPiAgZ3J1Yi1jb3JlL2NvbW1h
bmRzL2FwcGVuZGVkc2lnL3g1MDkuYyAgICAgICAgfCA5NjIgKysrKysrKysrKysrKysrKysrKwo+
ICAyIGZpbGVzIGNoYW5nZWQsIDEwMDAgaW5zZXJ0aW9ucygrKQo+ICBjcmVhdGUgbW9kZSAxMDA2
NDQgZ3J1Yi1jb3JlL2NvbW1hbmRzL2FwcGVuZGVkc2lnL3g1MDkuYwo+Cj4gZGlmZiAtLWdpdCBh
L2dydWItY29yZS9jb21tYW5kcy9hcHBlbmRlZHNpZy9hcHBlbmRlZHNpZy5oIGIvZ3J1Yi1jb3Jl
L2NvbW1hbmRzL2FwcGVuZGVkc2lnL2FwcGVuZGVkc2lnLmgKPiBpbmRleCBjYWM3ZmIwMmMuLmVm
MTcyY2M0MCAxMDA2NDQKPiAtLS0gYS9ncnViLWNvcmUvY29tbWFuZHMvYXBwZW5kZWRzaWcvYXBw
ZW5kZWRzaWcuaAo+ICsrKyBiL2dydWItY29yZS9jb21tYW5kcy9hcHBlbmRlZHNpZy9hcHBlbmRl
ZHNpZy5oCj4gQEAgLTI1LDYgKzI1LDI5IEBAIGV4dGVybiBhc24xX25vZGUgZ3J1Yl9nbnV0bHNf
cGtpeF9hc247Cj4KPiAgI2RlZmluZSBNQVhfT0lEX0xFTiAzMgo+Cj4gKy8qCj4gKyAqIE9uZSBv
ciBtb3JlIHg1MDkgY2VydGlmaWNhdGVzLgo+ICsgKiBXZSBkbyBsaW1pdGVkIHBhcnNpbmc6Cj4g
KyAqIGV4dHJhY3Rpbmcgb25seSB0aGUgdmVyc2lvbiwgc2VyaWFsLCBpc3N1ZXIsIHN1YmplY3Qs
IFJTQSBwdWJsaWMga2V5Cj4gKyAqIGFuZCBrZXkgc2l6ZS4KPiArICogQWxzbywgaG9sZCB0aGUg
c2hhMjU2LCBzaGEzODQsIGFuZCBzaGE1MTIgZmluZ2VycHJpbnQgb2YgdGhlIGNlcnRpZmljYXRl
Lgo+ICsgKi8KPiArc3RydWN0IHg1MDlfY2VydGlmaWNhdGUKPiArewo+ICsgIHN0cnVjdCB4NTA5
X2NlcnRpZmljYXRlICpuZXh0Owo+ICsgIGdydWJfdWludDhfdCB2ZXJzaW9uOwo+ICsgIGdydWJf
dWludDhfdCAqc2VyaWFsOwo+ICsgIGdydWJfc2l6ZV90IHNlcmlhbF9sZW47Cj4gKyAgY2hhciAq
aXNzdWVyOwo+ICsgIGdydWJfc2l6ZV90IGlzc3Vlcl9sZW47Cj4gKyAgY2hhciAqc3ViamVjdDsK
PiArICBncnViX3NpemVfdCBzdWJqZWN0X2xlbjsKPiArICAvKiBXZSBvbmx5IHN1cHBvcnQgUlNB
IHB1YmxpYyBrZXlzLiBUaGlzIGVuY29kZXMgW21vZHVsdXMsIHB1YmxpY0V4cG9uZW50XS4gKi8K
PiArICBnY3J5X21waV90IG1waXNbMl07Cj4gKyAgaW50IG1vZHVsdXNfc2l6ZTsKPiArICBjaGFy
IGZpbmdlcnByaW50WzNdWzY0XTsKClRoaXMgc2hvdWxkIGJlIGdydWJfdWludDhfdCBhbmQgaGVy
ZSB5b3Ugc2hvdWxkIGRlZmluZSBhbGwgY29uc3RhbnRzCm1lbnRpb25lZCBlYXJsaWVyIGluIHRo
ZSBjb21tZW50cyB0byBhbm90aGVyIHBhdGNoLgoKLi4uIGFuZCBpZiB5b3UgdXNlIHBsYWluIG51
bWJlcnMgZm9yIG1waXNbXSBpbmRleGluZyB5b3Ugc2hvdWxkIGRlZmluZQpyZWxldmFudCBjb25z
dGFudHMgYXMgd2VsbC4uLgoKRGFuaWVsCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5v
cmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
