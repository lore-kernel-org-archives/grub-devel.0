Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id ED40FCAC5B1
	for <grub-devel@archiver.kernel.org>; Thu, 25 Sep 2025 17:29:29 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v1plo-0000p2-0j; Thu, 25 Sep 2025 13:28:40 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1v1pll-0000oH-Vn
 for grub-devel@gnu.org; Thu, 25 Sep 2025 13:28:37 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1v1pld-0005cI-OV
 for grub-devel@gnu.org; Thu, 25 Sep 2025 13:28:37 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:40108 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1911364AblIYR2R (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 25 Sep 2025 19:28:17 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 25 Sep 2025 19:28:15 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
Cc: grub-devel@gnu.org, dja@axtens.net, jan.setjeeilers@oracle.com,
 julian.klode@canonical.com, mate.kukri@canonical.com,
 pjones@redhat.com, msuchanek@suse.com, mlewando@redhat.com,
 stefanb@linux.ibm.com, avnish@linux.ibm.com, nayna@linux.ibm.com,
 ssrish@linux.ibm.com, sridharm@linux.ibm.com
Subject: Re: [PATCH v12 21/22] docs/grub: Document signing GRUB with an
 appended signature
Message-ID: <20250925172815.g2bwvs76dgd32zeb@tomti.i.net-space.pl>
References: <20250922092814.39630-1-sudhakar@linux.ibm.com>
 <20250922092814.39630-22-sudhakar@linux.ibm.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20250922092814.39630-22-sudhakar@linux.ibm.com>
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

T24gTW9uLCBTZXAgMjIsIDIwMjUgYXQgMDI6NTg6MDJQTSArMDUzMCwgU3VkaGFrYXIgS3VwcHVz
YW15IHdyb3RlOgo+IFNpZ25pbmcgR1JVQiBmb3IgZmlybXdhcmUgdGhhdCB2ZXJpZmllcyBhbiBh
cHBlbmRlZCBzaWduYXR1cmUgaXMgYQo+IGJpdCBmaWRkbHkuIEkgZG9uJ3Qgd2FudCBwZW9wbGUg
dG8gaGF2ZSB0byBmaWd1cmUgaXQgb3V0IGZyb20gc2NyYXRjaAo+IHNvIGRvY3VtZW50IGl0IGhl
cmUuCj4KPiBTaWduZWQtb2ZmLWJ5OiBEYW5pZWwgQXh0ZW5zIDxkamFAYXh0ZW5zLm5ldD4KPiBT
aWduZWQtb2ZmLWJ5OiBTdWRoYWthciBLdXBwdXNhbXkgPHN1ZGhha2FyQGxpbnV4LmlibS5jb20+
Cj4gUmV2aWV3ZWQtYnk6IFN0ZWZhbiBCZXJnZXIgPHN0ZWZhbmJAbGludXguaWJtLmNvbT4KPiBS
ZXZpZXdlZC1ieTogQXZuaXNoIENob3VoYW4gPGF2bmlzaEBsaW51eC5pYm0uY29tPgo+IC0tLQo+
ICBkb2NzL2dydWIudGV4aSB8IDEwMiArKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysr
KysrKysrKysrKysrKysrCj4gIDEgZmlsZSBjaGFuZ2VkLCAxMDIgaW5zZXJ0aW9ucygrKQo+Cj4g
ZGlmZiAtLWdpdCBhL2RvY3MvZ3J1Yi50ZXhpIGIvZG9jcy9ncnViLnRleGkKPiBpbmRleCAzNTg5
NzVmYzguLjc0Nzc3YzA0MCAxMDA2NDQKPiAtLS0gYS9kb2NzL2dydWIudGV4aQo+ICsrKyBiL2Rv
Y3MvZ3J1Yi50ZXhpCj4gQEAgLTk2MTEsNiArOTYxMSwxMDggQEAgaW1hZ2Ugd29ya3MgdW5kZXIg
VUVGSSBzZWN1cmUgYm9vdCBhbmQgY2FuIG1haW50YWluIHRoZSBzZWN1cmUtYm9vdCBjaGFpbi4g
SXQKPiAgd2lsbCBhbHNvIGJlIG5lY2Vzc2FyeSB0byBlbnJvbGwgdGhlIHB1YmxpYyBrZXkgdXNl
ZCBpbnRvIGEgcmVsZXZhbnQgZmlybXdhcmUKPiAga2V5IGRhdGFiYXNlLgo+Cj4gK0BzZWN0aW9u
IFNpZ25pbmcgR1JVQiB3aXRoIGFuIGFwcGVuZGVkIHNpZ25hdHVyZQo+ICtUaGUgQGZpbGV7Y29y
ZS5lbGZ9IGl0c2VsZiBjYW4gYmUgc2lnbmVkIHdpdGggYSBMaW51eCBrZXJuZWwgbW9kdWxlLXN0
eWxlCj4gK2FwcGVuZGVkIHNpZ25hdHVyZSAoQHB4cmVme1VzaW5nIGFwcGVuZGVkIHNpZ25hdHVy
ZXN9KS4KPiArVG8gc3VwcG9ydCBJRUVFMTI3NSBwbGF0Zm9ybXMgd2hlcmUgdGhlIGJvb3QgaW1h
Z2UgaXMgb2Z0ZW4gbG9hZGVkIGRpcmVjdGx5Cj4gK2Zyb20gYSBkaXNrIHBhcnRpdGlvbiByYXRo
ZXIgdGhhbiBmcm9tIGEgZmlsZSBzeXN0ZW0sIHRoZSBAZmlsZXtjb3JlLmVsZn0KPiArY2FuIHNw
ZWNpZnkgdGhlIHNpemUgYW5kIGxvY2F0aW9uIG9mIHRoZSBhcHBlbmRlZCBzaWduYXR1cmUgd2l0
aCBhbiBFTEYKPiArTm90ZSBhZGRlZCBieSBAY29tbWFuZHtncnViLWluc3RhbGx9IG9yIEBjb21t
YW5ke2dydWItbWtpbWFnZX0uCj4gK0FuIGltYWdlIGNhbiBiZSBzaWduZWQgdGhpcyB3YXkgdXNp
bmcgdGhlIEBjb21tYW5ke3NpZ24tZmlsZX0gY29tbWFuZCBmcm9tCj4gK3RoZSBMaW51eCBrZXJu
ZWw6Cj4gKwo+ICtAaXRlbWl6ZQo+ICtAaXRlbSBTaWduaW5nIGEgR1JVQiBpbWFnZSB1c2luZyBh
IHNpbmdsZSBzaWduZXIga2V5LiBUaGUgZ3J1Yi5rZXkgaXMgeW91cgo+ICtwcml2YXRlIGtleSB1
c2VkIGZvciBHUlVCIHNpZ25pbmcsIGdydWIuZGVyIGlzIGEgY29ycmVzcG9uZGluZyBwdWJsaWMg
a2V5Cj4gKyhjZXJ0aWZpY2F0ZSkgdXNlZCBmb3IgR1JVQiBzaWduYXR1cmUgdmVyaWZpY2F0aW9u
LCBhbmQgdGhlIGtlcm5lbC5kZXIgaXMKPiAreW91ciBwdWJsaWMga2V5IChjZXJ0aWZpY2F0ZSkg
dXNlZCBmb3Iga2VybmVsIHNpZ25hdHVyZSB2ZXJpZmljYXRpb24uCj4gK0BleGFtcGxlCj4gK0Bn
cm91cAo+ICsjIERldGVybWluZSB0aGUgc2l6ZSBvZiB0aGUgYXBwZW5kZWQgc2lnbmF0dXJlLiBJ
dCBkZXBlbmRzIG9uIHRoZQo+ICsjIHNpZ25pbmcga2V5IGFuZCB0aGUgaGFzaCBhbGdvcml0aG0u
Cj4gKyMKPiArIyBTaWduaW5nIHRoZSAvZGV2L251bGwgd2l0aCBhbiBhcHBlbmRlZCBzaWduYXR1
cmUuCj4gKwo+ICtzaWduLWZpbGUgU0hBMjU2IGdydWIua2V5IGdydWIuZGVyIC9kZXYvbnVsbCAu
L2VtcHR5LnNpZwo+ICsKPiArIyBHZXQgdGhlIHNpemUgb2YgdGhlIHNpZ25hdHVyZS4KPiArCj4g
K0VNUFRZX1NJR19TSVpFPWBzdGF0IC1jICclcycgLi9lbXB0eS5zaWdgCj4gKwo+ICsjIFJlbW92
ZSB0aGUgZW1wdHkgZmlsZSBzaWduYXR1cmUuCj4gKwo+ICtybSAuL2VtcHR5LnNpZwo+ICsKPiAr
IyBCdWlsZCBhIEdSVUIgaW1hZ2Ugd2l0aCAkRU1QVFlfU0lHX1NJWkUgcmVzZXJ2ZWQgZm9yIHRo
ZSBzaWduYXR1cmUuCj4gKwo+ICtncnViLW1raW1hZ2UgLU8gcG93ZXJwYy1pZWVlMTI3NSAtbyBj
b3JlLmVsZi51bnNpZ25lZCAteCBrZXJuZWwuZGVyIFwKPiArICAtcCAvZ3J1YiAtLWFwcGVuZGVk
LXNpZ25hdHVyZS1zaXplICRFTVBUWV9TSUdfU0laRSBcCgpzLyRFTVBUWV9TSUdfU0laRS8kKHN0
YXQgLWMgJyVzJyAuL2VtcHR5LnNpZykvCgpUaGVuIGRyb3AgRU1QVFlfU0lHX1NJWkUgYXNzaWdu
bWVudCBhbmQgbW92ZSAicm0gLi9lbXB0eS5zaWciIGJlaGluZApncnViLW1raW1hZ2UgY29tbWFu
ZC4gVGhpcyB3YXkgd2UgY2FuIHNpbXBsaWZ5IHRoZSBwcm9jZXNzIGZ1cnRoZXIuLi4KCj4gKyAg
LS1tb2R1bGVzPSJhcHBlbmRlZHNpZyAuLi4iIC4uLgo+ICsKPiArIyBTaWduaW5nIGEgR1JVQiBp
bWFnZSB3aXRoIGFuIGFwcGVuZGVkIHNpZ25hdHVyZS4KPiArCj4gK3NpZ24tZmlsZSBTSEEyNTYg
Z3J1Yi5rZXkgZ3J1Yi5kZXIgY29yZS5lbGYudW5zaWduZWQgY29yZS5lbGYuc2lnbmVkCj4gKwo+
ICtAZW5kIGdyb3VwCj4gK0BlbmQgZXhhbXBsZQo+ICtAaXRlbSBTaWduaW5nIGEgR1JVQiBpbWFn
ZSB1c2luZyBtb3JlIHRoYW4gb25lIHNpZ25lciBrZXkuIFRoZSBncnViMS5rZXkgYW5kCj4gK2dy
dWIyLmtleSBhcmUgcHJpdmF0ZSBrZXlzIHVzZWQgZm9yIEdSVUIgc2lnbmluZywgZ3J1YjEuZGVy
IGFuZCBncnViMi5kZXIKPiArYXJlIGNvcnJlc3BvbmRpbmcgcHVibGljIGtleXMgKGNlcnRpZmlj
YXRlcykgdXNlZCBmb3IgR1JVQiBzaWduYXR1cmUgdmVyaWZpY2F0aW9uLgo+ICtUaGUga2VybmVs
MS5kZXIgYW5kIGtlcm5lbDIuZGVyIGFyZSB5b3VyIHB1YmxpYyBrZXlzIChjZXJ0aWZpY2F0ZXMp
IHVzZWQgZm9yCj4gK2tlcm5lbCBzaWduYXR1cmUgdmVyaWZpY2F0aW9uLgo+ICtAZXhhbXBsZQo+
ICtAZ3JvdXAKPiArIyBHZW5lcmF0ZSBhIHJhdyBzaWduYXR1cmUgZm9yIC9kZXYvbnVsbCBzaWdu
aW5nIHVzaW5nIE9wZW5TU0wuCj4gKwo+ICtvcGVuc3NsIGNtcyAtc2lnbiAtYmluYXJ5IC1ub2Nl
cnRzIC1pbiAvZGV2L251bGwgLXNpZ25lciBcCj4gKyAgZ3J1YjEuZGVyIC1pbmtleSBncnViMS5r
ZXkgLXNpZ25lciBncnViMi5kZXIgLWlua2V5IGdydWIyLmtleSBcCj4gKyAgLW91dCAuL2VtcHR5
LnA3cyAtb3V0Zm9ybSBERVIgLW5vYXR0ciAtbWQgc2hhMjU2Cj4gKwo+ICsjIFNpZ25pbmcgdGhl
IC9kZXYvbnVsbCB3aXRoIGFuIGFwcGVuZGVkIHNpZ25hdHVyZS4KPiArCj4gK3NpZ24tZmlsZSAt
cyAuL2VtcHR5LnA3cyBzaGEyNTYgL2Rldi9udWxsIC9kZXYvbnVsbCAuL2VtcHR5LnNpZ25lZAo+
ICsKPiArIyBHZXQgdGhlIHNpemUgb2YgdGhlIHNpZ25hdHVyZS4KPiArCj4gK0VNUFRZX1NJR19T
SVpFPWBzdGF0IC1jICclcycgLi9lbXB0eS5zaWduZWRgCj4gKwo+ICsjIFJlbW92ZSB0aGUgZW1w
dHkgZmlsZSBzaWduYXR1cmVzLgo+ICsKPiArcm0gLi9lbXB0eS5zaWduZWQgLi9lbXB0eS5wN3MK
PiArCj4gKyMgQnVpbGQgYSBHUlVCIGltYWdlIHdpdGggJEVNUFRZX1NJR19TSVpFIHJlc2VydmVk
IGZvciB0aGUgc2lnbmF0dXJlLgo+ICsKPiArZ3J1Yi1ta2ltYWdlIC1PIHBvd2VycGMtaWVlZTEy
NzUgLW8gY29yZS5lbGYudW5zaWduZWQgLXgga2VybmVsMS5kZXIgXAo+ICsgIGtlcm5lbDIuZGVy
IC1wIC9ncnViIC0tYXBwZW5kZWQtc2lnbmF0dXJlLXNpemUgJEVNUFRZX1NJR19TSVpFIFwKCkRp
dHRvLgoKT3RoZXJ3aXNlIExHVE0uIFNvLCBpZiB5b3UgZml4IHRoZXNlIHR3byBtaW5vciBpc3N1
ZXMgeW91IGNhbiBhZGQgbXkgUkIuLi4KCkRhbmllbAoKX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZl
bEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2
ZWwK
