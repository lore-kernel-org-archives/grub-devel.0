Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id F007AC7115A
	for <grub-devel@archiver.kernel.org>; Wed, 18 Jun 2025 16:53:27 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uRw1z-0005oy-QJ; Wed, 18 Jun 2025 12:52:59 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1uRw1y-0005oY-Ap
 for grub-devel@gnu.org; Wed, 18 Jun 2025 12:52:58 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1uRw1w-0007h2-8s
 for grub-devel@gnu.org; Wed, 18 Jun 2025 12:52:57 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:49942 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1919581AblFRQwx (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 18 Jun 2025 18:52:53 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 18 Jun 2025 18:52:51 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Sudhakar <sudhakar@linux.ibm.com>
Cc: grub-devel@gnu.org, dja@axtens.net, jan.setjeeilers@oracle.com,
 julian.klode@canonical.com, mate.kukri@canonical.com,
 pjones@redhat.com, nayna@linux.ibm.com, ssrish@linux.ibm.com,
 msuchanek@suse.com, mlewando@redhat.com, glin@suse.com,
 stefanb@linux.ibm.com, avnish@linux.ibm.com
Subject: Re: [PATCH v3 03/25] docs/grub: Document signing GRUB with an
 appended signature
Message-ID: <20250618165251.6d23hmww5rxlpzlm@tomti.i.net-space.pl>
References: <20250610155100.440044-1-sudhakar@linux.ibm.com>
 <20250610155100.440044-4-sudhakar@linux.ibm.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20250610155100.440044-4-sudhakar@linux.ibm.com>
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

T24gVHVlLCBKdW4gMTAsIDIwMjUgYXQgMDk6MjA6MzdQTSArMDUzMCwgU3VkaGFrYXIgd3JvdGU6
Cj4gRnJvbTogRGFuaWVsIEF4dGVucyA8ZGphQGF4dGVucy5uZXQ+Cj4KPiBTaWduaW5nIEdSVUIg
Zm9yIGZpcm13YXJlIHRoYXQgdmVyaWZpZXMgYW4gYXBwZW5kZWQgc2lnbmF0dXJlIGlzIGEKPiBi
aXQgZmlkZGx5LiBJIGRvbid0IHdhbnQgcGVvcGxlIHRvIGhhdmUgdG8gZmlndXJlIGl0IG91dCBm
cm9tIHNjcmF0Y2gKPiBzbyBkb2N1bWVudCBpdCBoZXJlLgo+Cj4gU2lnbmVkLW9mZi1ieTogRGFu
aWVsIEF4dGVucyA8ZGphQGF4dGVucy5uZXQ+Cj4gU2lnbmVkLW9mZi1ieTogU3VkaGFrYXIgS3Vw
cHVzYW15IDxzdWRoYWthckBsaW51eC5pYm0uY29tPgo+IFJldmlld2VkLWJ5OiBTdGVmYW4gQmVy
Z2VyIDxzdGVmYW5iQGxpbnV4LmlibS5jb20+Cj4gUmV2aWV3ZWQtYnk6IEF2bmlzaCBDaG91aGFu
IDxhdm5pc2hAbGludXguaWJtLmNvbT4KPiAtLS0KPiAgZG9jcy9ncnViLnRleGkgfCA0OCArKysr
KysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysKPiAgMSBmaWxlIGNo
YW5nZWQsIDQ4IGluc2VydGlvbnMoKykKPgo+IGRpZmYgLS1naXQgYS9kb2NzL2dydWIudGV4aSBi
L2RvY3MvZ3J1Yi50ZXhpCj4gaW5kZXggMzIwZmEyMTI0Li5jZDczYWM2YmYgMTAwNjQ0Cj4gLS0t
IGEvZG9jcy9ncnViLnRleGkKPiArKysgYi9kb2NzL2dydWIudGV4aQo+IEBAIC05Mzc5LDYgKzkz
NzksNTQgQEAgaW1hZ2Ugd29ya3MgdW5kZXIgVUVGSSBzZWN1cmUgYm9vdCBhbmQgY2FuIG1haW50
YWluIHRoZSBzZWN1cmUtYm9vdCBjaGFpbi4gSXQKPiAgd2lsbCBhbHNvIGJlIG5lY2Vzc2FyeSB0
byBlbnJvbGwgdGhlIHB1YmxpYyBrZXkgdXNlZCBpbnRvIGEgcmVsZXZhbnQgZmlybXdhcmUKPiAg
a2V5IGRhdGFiYXNlLgo+Cj4gK0BzZWN0aW9uIFNpZ25pbmcgR1JVQiB3aXRoIGFuIGFwcGVuZGVk
IHNpZ25hdHVyZQo+ICtUaGUgQGZpbGV7Y29yZS5pbWd9IGl0c2VsZiBjYW4gYmUgc2lnbmVkIHdp
dGggYSBMaW51eCBrZXJuZWwgbW9kdWxlLXN0eWxlCj4gK2FwcGVuZGVkIHNpZ25hdHVyZS4KPiAr
VG8gc3VwcG9ydCBJRUVFMTI3NSBwbGF0Zm9ybXMgd2hlcmUgdGhlIGJvb3QgaW1hZ2UgaXMgb2Z0
ZW4gbG9hZGVkIGRpcmVjdGx5Cj4gK2Zyb20gYSBkaXNrIHBhcnRpdGlvbiByYXRoZXIgdGhhbiBm
cm9tIGEgZmlsZSBzeXN0ZW0sIHRoZSBAZmlsZXtjb3JlLmltZ30KPiArY2FuIHNwZWNpZnkgdGhl
IHNpemUgYW5kIGxvY2F0aW9uIG9mIHRoZSBhcHBlbmRlZCBzaWduYXR1cmUgd2l0aCBhbiBFTEYK
PiArbm90ZSBhZGRlZCBieSBAY29tbWFuZHtncnViLWluc3RhbGx9Lgo+ICtBbiBpbWFnZSBjYW4g
YmUgc2lnbmVkIHRoaXMgd2F5IHVzaW5nIHRoZSBAY29tbWFuZHtzaWduLWZpbGV9IGNvbW1hbmQg
ZnJvbQo+ICt0aGUgTGludXgga2VybmVsOgo+ICtAZXhhbXBsZQo+ICtAZ3JvdXAKPiArIyBncnVi
LmtleSBpcyB5b3VyIHByaXZhdGUga2V5IGFuZCBjZXJ0aWZpY2F0ZS5kZXIgaXMgeW91ciBwdWJs
aWMga2V5Cj4gKyMga2VybmVsLmRlciBpcyB5b3VyIGtlcm5lbCBzaWduaW5nIHB1YmxpYyBrZXkK
PiArIyBGb3Igc2luZ2xlIHNpZ25hdHVyZToKPiArIyBEZXRlcm1pbmUgdGhlIHNpemUgb2YgdGhl
IGFwcGVuZGVkIHNpZ25hdHVyZS4gSXQgZGVwZW5kcyBvbiB0aGUgc2lnbmluZwo+ICsjIGNlcnRp
ZmljYXRlIGFuZCB0aGUgaGFzaCBhbGdvcml0aG0KPiArc2lnbi1maWxlIFNIQTI1NiBncnViLmtl
eSBjZXJ0aWZpY2F0ZS5kZXIgL2Rldi9udWxsIC9kZXYvbnVsbC5zaWcKClBsZWFzZSBkbyBub3Qg
Y3JlYXRlIHJhbmRvbSBmaWxlcyBpbiB0aGUgL2RldiBkaXJlY3RvcnkuIEFuZCBwcm9iYWJseQpz
L251bGwuc2lnL2VtcHR5LnNpZy8uLi4KCj4gK1NJR19TSVpFPWBzdGF0IC1jICclcycgL2Rldi9u
dWxsLnNpZ2AKCnMvU0lHX1NJWkUvRU1QVFlfU0lHX1NJWkUvCgo+ICsjIEJ1aWxkIGEgR1JVQiBp
bWFnZSB3aXRoICRTSUdfU0laRSByZXNlcnZlZCBmb3IgdGhlIHNpZ25hdHVyZQo+ICtncnViLWlu
c3RhbGwgLS1hcHBlbmRlZC1zaWduYXR1cmUtc2l6ZSAkU0lHX1NJWkUgLS1tb2R1bGVzPSIuLi4i
IC4uLgo+ICsgICAgICAgICAgICAgICAgICAgICAgb3IKPiArZ3J1Yi1ta2ltYWdlIC1PIHBvd2Vy
cGMtaWVlZTEyNzUgLW8gY29yZS5lbGYudW5zaWduZWQgLXgga2VybmVsLmRlciAtcCAvZ3J1YjIK
PiArLS1hcHBlbmRlZC1zaWduYXR1cmUtc2l6ZSAkU0lHX1NJWkUgLS1tb2R1bGVzPSIuLi4iIC4u
Lgo+ICsjIHNpZ24gdGhlIEdSVUIgaW1hZ2Ugd2l0aCBhbiBhcHBlbmRlZCBzaWduYXR1cmUKPiAr
c2lnbi1maWxlIFNIQTI1NiBncnViLmtleSBjZXJ0aWZpY2F0ZS5kZXIgY29yZS5lbGYudW5zaWdu
ZWQgY29yZS5lbGYuc2lnbmVkCj4gKyMgRm9yIE11bHRpcGxlIHNpZ25hdHVyZToKPiArIyBEZXRl
cm1pbmUgdGhlIHNpemUgb2YgdGhlIGFwcGVuZGVkIHNpZ25hdHVyZQo+ICtvcGVuc3NsIGNtcyAt
c2lnbiAtYmluYXJ5IC1ub2NlcnRzIC1pbiAvZGV2L251bGwgLXNpZ25lciBjZXJ0aWZpY2F0ZS5w
ZW0gLWlua2V5IGdydWIua2V5Cj4gKy1zaWduZXIgY2VydGlmaWNhdGUxLnBlbSAtaW5rZXkgZ3J1
YjEua2V5IC1vdXQgL2Rldi9udWxsLnA3cyAtb3V0Zm9ybSBERVIgLW5vYXR0ciAtbWQgc2hhMjU2
CgpZb3UgZ2x1ZSBhbGwgbGluZXMgdG9nZXRoZXIgYW5kIGl0IGlzIG5vdCBwb3NzaWJsZSB0byBn
ZXQgd2hlcmUgYQpjb21tYW5kIHN0YXJ0cyBhbmQgZW5kcy4gSWYgeW91IHdhbnQgYnJlYWsgbGlu
ZXMgdGhlIHR3byBsaW5lcyBhYm92ZQpzaG91bGQgYmUgcHJlc2VudGVkIGluIHRoZSBkb2NzIGlu
IHRoZSBmb2xsb3dpbmcgd2F5OgoKb3BlbnNzbCBjbXMgLXNpZ24gLWJpbmFyeSAtbm9jZXJ0cyAt
aW4gL2Rldi9udWxsIC1zaWduZXIgY2VydGlmaWNhdGUucGVtIC1pbmtleSBncnViLmtleSBcCiAg
LXNpZ25lciBjZXJ0aWZpY2F0ZTEucGVtIC1pbmtleSBncnViMS5rZXkgLW91dCAvZGV2L251bGwu
cDdzIC1vdXRmb3JtIERFUiAtbm9hdHRyIC1tZCBzaGEyNTYKCkluIGdlbmVyYWwgSSBzdWdnZXN0
IHRvIGFkZCBlbXB0eSBsaW5lIGFmdGVyIGVhY2ggY29tbWFuZC4KCj4gK3NpZ24tZmlsZSAtcyAv
ZGV2L251bGwucDdzIHNoYTI1NiAvZGV2L251bGwgL2Rldi9udWxsIC9kZXYvbnVsbC5zaWduZWQK
CkFnYWluLCBwbGVhc2UgZG8gbm90IHBvbGx1dGUgL2RldiBkaXJlY3RvcnkuCgo+ICtTSUdfU0la
RT1gc3RhdCAtYyAnJXMnIC9kZXYvbnVsbC5zaWduZWRgCj4gKyMgQnVpbGQgYSBHUlVCIGltYWdl
IHdpdGggJFNJR19TSVpFIHJlc2VydmVkIGZvciB0aGUgc2lnbmF0dXJlCj4gK2dydWItaW5zdGFs
bCAtLWFwcGVuZGVkLXNpZ25hdHVyZS1zaXplICRTSUdfU0laRSAtLW1vZHVsZXM9Ii4uLiIgLi4u
Cj4gKyAgICAgICAgICAgICAgICAgICAgICAgICBvcgo+ICtncnViLW1raW1hZ2UgLU8gcG93ZXJw
Yy1pZWVlMTI3NSAtbyBjb3JlLmVsZi51bnNpZ25lZCAteCBrZXJuZWwuZGVyIC1wIC9ncnViMiAt
LWFwcGVuZGVkLXNpZ25hdHVyZS1zaXplICRTSUdfU0laRQo+ICstLW1vZHVsZXM9Ii4uLiIgLi4u
Cj4gKyMgZ2VuZXJhdGUgcmF3IHNpZ25hdHVyZQo+ICtvcGVuc3NsIGNtcyAtc2lnbiAtYmluYXJ5
IC1ub2NlcnRzIC1pbiBjb3JlLmVsZi51bnNpZ25lZCAtc2lnbmVyIGNlcnRpZmljYXRlLnBlbQo+
ICstaW5rZXkgZ3J1Yi5rZXkgLXNpZ25lciBjZXJ0aWZpY2F0ZTEucGVtIC1pbmtleSBncnViMS5r
ZXkgLW91dCBjb3JlLnA3cyAtb3V0Zm9ybSBERVIgLW5vYXR0ciAtbWQgc2hhMjU2CgpTYW1lIHBy
b2JsZW0uIE1pc3NpbmcgbGluZSBjb250aW51YXRpb24gYXMgYWJvdmUuIFBsZWFzZSBmaXggc2lt
aWxhcgpwcm9ibGVtcyBldmVyeXdoZXJlLi4uCgpBbmQgSSBzdWdnZXN0IHRvIGFkZCBhIGNvbW1h
bmQgdG8gcmVtb3ZlIGFsbCB0ZW1wb3JhcnkgZmlsZXMuCgpEYW5pZWwKCl9fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0
CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5m
by9ncnViLWRldmVsCg==
