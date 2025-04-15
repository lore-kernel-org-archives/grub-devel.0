Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 40661C369BA
	for <grub-devel@archiver.kernel.org>; Tue, 15 Apr 2025 15:29:01 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1u4iCn-0004f1-NW; Tue, 15 Apr 2025 11:28:09 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1u4iCl-0004eH-A6
 for grub-devel@gnu.org; Tue, 15 Apr 2025 11:28:07 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1u4iCi-0005f5-4x
 for grub-devel@gnu.org; Tue, 15 Apr 2025 11:28:07 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:53400 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2216682AblDOP2A (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 15 Apr 2025 17:28:00 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 15 Apr 2025 17:27:59 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Leo Sandoval via Grub-devel <grub-devel@gnu.org>
Cc: Leo Sandoval <lsandova@redhat.com>
Subject: Re: [PATCH 2/2] Prepend debug traces with absolute and relative
 timestamps
Message-ID: <20250415152759.634bdj2kreizsne5@tomti.i.net-space.pl>
References: <20250411220105.311277-1-lsandova@redhat.com>
 <20250411220105.311277-2-lsandova@redhat.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20250411220105.311277-2-lsandova@redhat.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001,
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

T24gRnJpLCBBcHIgMTEsIDIwMjUgYXQgMDQ6MDE6MDVQTSAtMDYwMCwgTGVvIFNhbmRvdmFsIHZp
YSBHcnViLWRldmVsIHdyb3RlOgo+IEZyb206IFJlbmF1ZCBNw6l0cmljaCA8cm1ldHJpY2hAcmVk
aGF0LmNvbT4KPgo+IERlYnVnIHRyYWNlcyB3aXRoIHRpbWVzdGFtcHMgYXJlIHVzZWZ1bCB0byBk
ZXRlY3QgcGVyZm9ybWFuY2UKPiBpc3N1ZXMuIFRvIGVuYWJsZSBpdCwgaW5jbHVkZSAnLS13aXRo
LWRlYnVnLXRpbWVzdGFtcHMnIGFyZ3VtZW50IG9uCj4gdGhlIGNvbmZpZ3VyZSBzdGVwLgo+Cj4g
U2lnbmVkLW9mZi1ieTogUmVuYXVkIE3DqXRyaWNoIDxybWV0cmljaEByZWRoYXQuY29tPgo+IFNp
Z25lZC1vZmYtYnk6IExlbyBTYW5kb3ZhbCA8bHNhbmRvdmFAcmVkaGF0LmNvbT4KPiAtLS0KPiAg
Y29uZmlnLmguaW4gICAgICAgICAgIHwgIDEgKwo+ICBjb25maWd1cmUuYWMgICAgICAgICAgfCAx
OCArKysrKysrKysrKysrKysrKysKPiAgZ3J1Yi1jb3JlL2tlcm4vbWlzYy5jIHwgMjEgKysrKysr
KysrKysrKysrKysrKysrCj4gIDMgZmlsZXMgY2hhbmdlZCwgNDAgaW5zZXJ0aW9ucygrKQo+Cj4g
ZGlmZiAtLWdpdCBhL2NvbmZpZy5oLmluIGIvY29uZmlnLmguaW4KPiBpbmRleCA5YjFkMzk5NzE4
Li5lMGUyN2E4YTZhIDEwMDY0NAo+IC0tLSBhL2NvbmZpZy5oLmluCj4gKysrIGIvY29uZmlnLmgu
aW4KPiBAQCAtMTYsNiArMTYsNyBAQAo+ICAvKiBEZWZpbmUgdG8gMSB0byBlbmFibGUgZGlzayBj
YWNoZSBzdGF0aXN0aWNzLiAgKi8KPiAgI2RlZmluZSBESVNLX0NBQ0hFX1NUQVRTIEBESVNLX0NB
Q0hFX1NUQVRTQAo+ICAjZGVmaW5lIEJPT1RfVElNRV9TVEFUUyBAQk9PVF9USU1FX1NUQVRTQAo+
ICsjZGVmaW5lIERFQlVHX1dJVEhfVElNRVNUQU1QUyBAREVCVUdfV0lUSF9USU1FU1RBTVBTQAo+
Cj4gIC8qIFdlIGRvbid0IG5lZWQgdGhvc2UuICAqLwo+ICAjZGVmaW5lIE1JTklMWk9fQ0ZHX1NL
SVBfTFpPX1BUUiAxCj4gZGlmZiAtLWdpdCBhL2NvbmZpZ3VyZS5hYyBiL2NvbmZpZ3VyZS5hYwo+
IGluZGV4IDgzZTNkZGY5MDguLjM0ZmI5YTAxYWQgMTAwNjQ0Cj4gLS0tIGEvY29uZmlndXJlLmFj
Cj4gKysrIGIvY29uZmlndXJlLmFjCj4gQEAgLTE2NTcsNiArMTY1NywxNyBAQCBlbHNlCj4gIGZp
Cj4gIEFDX1NVQlNUKFtCT09UX1RJTUVfU1RBVFNdKQo+Cj4gK0FDX0FSR19XSVRIKFtkZWJ1Zy10
aW1lc3RhbXBzXSwKPiArCSAgIEFTX0hFTFBfU1RSSU5HKFstLXdpdGgtZGVidWctdGltZXN0YW1w
c10sCj4gKyAgICAgICAgICAgICAgICAgICAgICAgICAgW3ByZXBlbmQgZGVidWcgdHJhY2VzIHdp
dGggYWJzb2x1dGUgYW5kIHJlbGF0aXZlIHRpbWVzdGFtcHNdKSkKPiArCj4gK2lmIHRlc3QgeCR3
aXRoX2RlYnVnX3RpbWVzdGFtcHMgPSB4eWVzOyB0aGVuCj4gKyAgREVCVUdfV0lUSF9USU1FU1RB
TVBTPTEKPiArZWxzZQo+ICsgIERFQlVHX1dJVEhfVElNRVNUQU1QUz0wCj4gK2ZpCj4gK0FDX1NV
QlNUKFtERUJVR19XSVRIX1RJTUVTVEFNUFNdKQo+ICsKPiAgQUNfQVJHX0VOQUJMRShbZ3J1Yi1l
bXUtc2RsMl0sCj4gIAkgICAgICBbQVNfSEVMUF9TVFJJTkcoWy0tZW5hYmxlLWdydWItZW11LXNk
bDJdLAo+ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIFtidWlsZCBhbmQgaW5zdGFsbCB0
aGUgYGdydWItZW11JyBkZWJ1Z2dpbmcgdXRpbGl0eSB3aXRoIFNETDIgc3VwcG9ydCAoZGVmYXVs
dD1ndWVzc2VkKV0pXSkKPiBAQCAtMjI0NSw2ICsyMjU2LDcgQEAgQU1fQ09ORElUSU9OQUwoW0NP
TkRfQVBQTEVfTElOS0VSXSwgW3Rlc3QgeCRUQVJHRVRfQVBQTEVfTElOS0VSID0geDFdKQo+ICBB
TV9DT05ESVRJT05BTChbQ09ORF9FTkFCTEVfRUZJRU1VXSwgW3Rlc3QgeCRlbmFibGVfZWZpZW11
ID0geHllc10pCj4gIEFNX0NPTkRJVElPTkFMKFtDT05EX0VOQUJMRV9DQUNIRV9TVEFUU10sIFt0
ZXN0IHgkRElTS19DQUNIRV9TVEFUUyA9IHgxXSkKPiAgQU1fQ09ORElUSU9OQUwoW0NPTkRfRU5B
QkxFX0JPT1RfVElNRV9TVEFUU10sIFt0ZXN0IHgkQk9PVF9USU1FX1NUQVRTID0geDFdKQo+ICtB
TV9DT05ESVRJT05BTChbQ09ORF9ERUJVR19XSVRIX1RJTUVTVEFNUFNdLCBbdGVzdCB4JERFQlVH
X1dJVEhfVElNRVNUQU1QUyA9IHgxXSkKPgo+ICBBTV9DT05ESVRJT05BTChbQ09ORF9IQVZFX0NY
WF0sIFt0ZXN0IHgkSEFWRV9DWFggPSB4eWVzXSkKPgo+IEBAIC0yMzQ2LDYgKzIzNTgsMTIgQEAg
ZWxzZQo+ICBlY2hvIFdpdGggYm9vdCB0aW1lIHN0YXRpc3RpY3M6IE5vCj4gIGZpCj4KPiAraWYg
WyB4IiR3aXRoX2RlYnVnX3RpbWVzdGFtcHMiID0geHllcyBdOyB0aGVuCj4gK2VjaG8gRGVidWcg
dHJhY2VzIHdpdGggdGltZXN0YW1wczogWWVzCj4gK2Vsc2UKPiArZWNobyBEZWJ1ZyB0cmFjZXMg
d2l0aCB0aW1lc3RhbXBzOiBObwo+ICtmaQo+ICsKPiAgaWYgWyB4IiRlZmllbXVfZXhjdXNlIiA9
IHggXTsgdGhlbgo+ICBlY2hvIGVmaWVtdSBydW50aW1lOiBZZXMKPiAgZWxzZQo+IGRpZmYgLS1n
aXQgYS9ncnViLWNvcmUva2Vybi9taXNjLmMgYi9ncnViLWNvcmUva2Vybi9taXNjLmMKPiBpbmRl
eCA5MGM3MWQ3Y2VhLi45NjdjMDE1ODhkIDEwMDY0NAo+IC0tLSBhL2dydWItY29yZS9rZXJuL21p
c2MuYwo+ICsrKyBiL2dydWItY29yZS9rZXJuL21pc2MuYwo+IEBAIC0yNiw2ICsyNiw5IEBACj4g
ICNpbmNsdWRlIDxncnViL2kxOG4uaD4KPiAgI2luY2x1ZGUgPGdydWIvdHlwZXMuaD4KPiAgI2lu
Y2x1ZGUgPGdydWIvY2hhcnNldC5oPgo+ICsjaWYgREVCVUdfV0lUSF9USU1FU1RBTVBTCj4gKyNp
bmNsdWRlIDxncnViL3RpbWUuaD4KPiArI2VuZGlmCj4KPiAgdW5pb24gcHJpbnRmX2FyZwo+ICB7
Cj4gQEAgLTIzNSw5ICsyMzgsMjcgQEAgZ3J1Yl9yZWFsX2RwcmludGYgKGNvbnN0IGNoYXIgKmZp
bGUsIGNvbnN0IGNoYXIgKmZ1bmN0aW9uLCBjb25zdCBpbnQgbGluZSwgY29uc3QKPiAgCQkgICBj
b25zdCBjaGFyICpmbXQsIC4uLikKPiAgewo+ICAgIHZhX2xpc3QgYXJnczsKPiArI2lmIERFQlVH
X1dJVEhfVElNRVNUQU1QUwo+ICsgIHN0YXRpYyBsb25nIHVuc2lnbmVkIGludCBsYXN0X3RpbWUg
PSAwOwoKUGxlYXNlIHVzZSBncnViX3VpbnQ2NF90IGV2ZXJ5d2hlcmUuLi4KCj4gKyAgc3RhdGlj
IGludCBsYXN0X2hhZF9jciA9IDE7CgpzL19jci9fbGYvCnMvaW50L2Jvb2wvIGFuZCB0cnVlL2Zh
bHNlIHBsZWFzZS4uLgoKPiArI2VuZGlmCj4KPiAgICBpZiAoZ3J1Yl9kZWJ1Z19lbmFibGVkIChj
b25kaXRpb24pKQo+ICAgICAgewo+ICsjaWYgREVCVUdfV0lUSF9USU1FU1RBTVBTCj4gKyAgICAg
IC8qIERvbid0IHByaW50IHRpbWVzdGFtcCBpZiBsYXN0IHByaW50ZWQgbWVzc2FnZSBpc24ndCB0
ZXJtaW5hdGVkIHlldCAqLwo+ICsgICAgICBpZiAobGFzdF9oYWRfY3IpIHsKCldoYXQgYWJvdXQg
bXVsdGlsaW5lIHN0cmluZ3MsIGUuZy4gIkFCQ1xuREVGXG4iPwoKPiArICAgICAgICBsb25nIHVu
c2lnbmVkIGludCB0bWFicyA9IChsb25nIHVuc2lnbmVkIGludCkgZ3J1Yl9nZXRfdGltZV9tcygp
Owo+ICsgICAgICAgIGxvbmcgdW5zaWduZWQgaW50IHRtcmVsID0gdG1hYnMgLSBsYXN0X3RpbWU7
Cj4gKyAgICAgICAgbGFzdF90aW1lID0gdG1hYnM7CgpzL2xhc3RfdGltZS90aW1lX2xhc3QvCnMv
dG1hYnMvdGltZV9hYnMvCnMvdG1yZWwvdGltZV9yZWwvCgo+ICsgICAgICAgIGdydWJfcHJpbnRm
ICgiJTNsdS4lMDNsdXM6JTJsdS4lMDNsdXM6IiwgdG1hYnMgLyAxMDAwLCB0bWFicyAlIDEwMDAs
IHRtcmVsIC8gMTAwMCwgdG1yZWwgJSAxMDAwKTsKCklmIHlvdSB1c2UgZ3J1Yl91aW50NjRfdCBl
dmVyeXdoZXJlIHRoZW4gUFJJZEdSVUJfSU5UNjRfVCBtYWNybwppcyB5b3VyIGZyaWVuZC4uLgoK
RGFuaWVsCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpH
cnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5n
bnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
