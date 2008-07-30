Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KOGMk-0006Jl-U1
	for mharc-grub-devel@gnu.org; Wed, 30 Jul 2008 14:25:38 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KOGMh-0006JI-9g
	for grub-devel@gnu.org; Wed, 30 Jul 2008 14:25:35 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KOGMe-0006J3-S4
	for grub-devel@gnu.org; Wed, 30 Jul 2008 14:25:33 -0400
Received: from [199.232.76.173] (port=41265 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KOGMe-0006Iz-Jc
	for grub-devel@gnu.org; Wed, 30 Jul 2008 14:25:32 -0400
Received: from rv-out-0708.google.com ([209.85.198.240]:46739)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <lordhabbit@gmail.com>) id 1KOGMe-0004qm-AR
	for grub-devel@gnu.org; Wed, 30 Jul 2008 14:25:32 -0400
Received: by rv-out-0708.google.com with SMTP id k29so137209rvb.6
	for <grub-devel@gnu.org>; Wed, 30 Jul 2008 11:25:31 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=AgJ9CJDlWsx8W7PzRXJ/z8HESkehFvC+mtkj5hdxMA8=;
	b=uit2EZ0/44H6WQcpNOQrN84FKBp639fHCGO5MmgAiZo4BCB/McXOs0RqWCJMT/xVSN
	tmuv9EbBEh7nvcqr8xxKsrAqi1SirJgMuuNNSsaMX9yfmwy0nlJgFIfFmJHvVd/uZKf+
	eI+126qAaSjKObB6Tz1qXQG++R/iSudxy7S0I=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=XxYBBjxF+4FF954Z0QlHSYKk0NtWqMfUND7OHROGusz+wgTJcXSbgUuP/2tlTIf82p
	N0r++xot+Dd4eqQhxZWD53CNceYY7S5XQvWT/aiVCOEFJRstb/DIWBbtPqxeXUsAitBg
	niuNgUZHCSydXGHXoLXWSRkgQLCunn9dEtfjM=
Received: by 10.141.106.14 with SMTP id i14mr1935552rvm.152.1217442331394;
	Wed, 30 Jul 2008 11:25:31 -0700 (PDT)
Received: by 10.140.139.2 with HTTP; Wed, 30 Jul 2008 11:25:31 -0700 (PDT)
Message-ID: <bda1cfca0807301125g4f86c39fvd8027d98fdfea445@mail.gmail.com>
Date: Wed, 30 Jul 2008 20:25:31 +0200
From: "=?UTF-8?Q?Javier_Mart=C3=ADn?=" <lordhabbit@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <1217449002.13339.7.camel@localhost>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: base64
Content-Disposition: inline
References: <1217442556.13410.7.camel@localhost> <1217435737.27405.9.camel@dv>
	<1217446618.13410.22.camel@localhost>
	<bda1cfca0807301100h160559acyd8b14111076a06f3@mail.gmail.com>
	<1217449002.13339.7.camel@localhost>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: Is it possble to use /dev/disk/by-id/ in grub.conf?
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 30 Jul 2008 18:25:35 -0000

MjAwOC83LzMwIEFuaXJ1ZGRoYSA8bWFpbGluZ19saXN0QG9yYW5nZS5ubD46Cj4KPiBPbiBXZWQs
IDIwMDgtMDctMzAgYXQgMjA6MDAgKzAyMDAsIEphdmllciBNYXJ0w61uIHdyb3RlOgo+Cj4+IElm
IHlvdXIgcHJvYmxlbSBpcyB3aGF0IGRldmljZSBuYW1lIHRvIHBhc3MgdG8gdGhlIGtlcm5lbCBj
b21tYW5kCj4+IGxpbmUsIHlvdSBjYW4gdXNlIGEgbGluZSBsaWtlOgo+PiAgICAgbGludXggL3Zt
bGludXogcm9vdD1VVUlEPWRpc2t1dWlkaGVyZQo+PiBhbmQgdGhlIHNhbWUgd2l0aCBMQUJFTD0g
aWYgeW91ciBpbml0cmQgc3VwcG9ydHMgdGhlbSAobGlrZSBVYnVudHUncwo+PiBkZWZhdWx0IGlu
aXRyZCBvciBHZW50b28ncyBgZ2Vua2VybmVsJyBpbml0cmQpLgo+PiBJZiwgb24gdGhlIG90aGVy
IGhhbmQsIHlvdXIgcHJvYmxlbSBpcyB3aGF0IGRldmljZSB0byB1c2UgaW4gR1JVQiwgSQo+PiB0
aGluayB0aGVyZSBpcyBhIGBzZWFyY2gnIGNvbW1hbmQgeW91IGNhbiBpbnZlc3RpZ2F0ZS4KPj4K
Pgo+IElmIEkgdW5kZXJzdGFuZCB5b3UgY29ycmVjdGx5IEkgaGF2ZSB0byBhZGQgdGhlIGZvbGxv
d2luZyBsaW5lIHRvIG15Cj4gZ3J1Yi5jb25mOgo+Cj4+IHRpdGxlPUdlbnRvbyBMaW51eCAoMi42
LjI1LWdlbnRvby1yNikKPj4gcm9vdCAoaGQwLDEpCj4+IGtlcm5lbCAvYm9vdC9rZXJuZWwtZ2Vu
a2VybmVsLXg4Ni0yLjYuMjUtZ2VudG9vLXI2IHJvb3Q9L2Rldi9yYW0wIGluaXQ9L2xpbnV4cmMg
cmFtZGlzaz04MTkyIHJlYWxfcm9vdD1MQUJFTD1teV9sYWJlbCB1ZGV2CgpPaCwgc29ycnksIEkg
ZGlkbid0IHJlYWxpemUgeW91IHdlcmUgdGFsa2luZyBhYm91dCBHUlVCIExlZ2FjeSAodGhpcwps
aXN0IGlzIG1vc3RseSBhYm91dCB0aGUgZGV2ZWxvcG1lbnQgb2YgR1JVQiAyKS4gSSB0aGluayB5
b3UgYXJlCm1pc3Npbmcgc29tZSAiaW5pdHJkIiAoR1JVQjIpIG9yICJtb2R1bGUiIChHUlVCMT8p
IGxpbmUgYWZ0ZXIgdGhlCiJsaW51eCIgKEdSVUIyKSBvciAia2VybmVsIiAoR1JVQjEpIGxpbmUg
LSBhbmQgdGhlIGdlbmtlcm5lbCBsaW5lCnNob3VsZCBub3QgYmUgaW4gdGhlIEdSVUIgY29uZmln
IGZpbGVzIGF0IGFsbC4gVGhlIGV4YWN0IGJvb3QKcGFyYW1ldGVycyBhbmQgY29uZmlndXJhdGlv
biBzaG91bGQgYmUgaW4gdGhlIEdlbnRvbyBkb2N1bWVudGF0aW9uOiBpZgpJIHJlbWVtYmVyIG15
IEdlbnRvbyB0aW1lcyBjb3JyZWN0bHksIHRoZSBIYW5kYm9vayBzaG91bGQgaGF2ZSBhbGwgdGhl
CmluZm8geW91IG5lZWQuIElmIHlvdSBtYWlsIG1lIGEgbGluayB0byB0aGUgcG9zdCByZWxhdGVk
IHRvIHRoaXMgaXNzdWUKaW4gdGhlIEdlbnRvbyBmb3J1bXMsIEkgY2FuIGFuc3dlciB5b3UgYmV0
dGVyIHRoYW4gaW4gdGhpcyBsaXN0LgoKPj4gZ2Vua2VybmVsIC0taW5zdGFsbCAtLWJvb3Rsb2Fk
ZXI9Z3J1YiAtLW1lbnVjb25maWcgLS1kaXNrbGFiZWwgYWxsCj4KPiBGdXJ0aGVybW9yZSBJIGhh
dmUgdG8gYnVpbGQgZ2Vua2VybmVsIHdpdGggdGhlICItLWRpc2tsYWJlbCIgb3B0aW9uIHRvIG1h
a2UgaXQgd29yayByaWdodD8KPgo+PiBnZW5rZXJuZWwgLS1pbnN0YWxsIC0tYm9vdGxvYWRlcj1n
cnViIC0tbWVudWNvbmZpZyAtLWRpc2tsYWJlbCBhbGwKPgo+Cj4gVGhhbmtzLAo+Cj4gQW5pcnVk
ZGhhCj4KPgo+Cj4KPiBfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fXwo+IEdydWItZGV2ZWwgbWFpbGluZyBsaXN0Cj4gR3J1Yi1kZXZlbEBnbnUub3JnCj4gaHR0
cDovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCj4K


