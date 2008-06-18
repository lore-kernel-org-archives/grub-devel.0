Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K8raA-0001iJ-1N
	for mharc-grub-devel@gnu.org; Wed, 18 Jun 2008 02:55:50 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K8ra8-0001hf-E4
	for grub-devel@gnu.org; Wed, 18 Jun 2008 02:55:48 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K8ra7-0001hH-02
	for grub-devel@gnu.org; Wed, 18 Jun 2008 02:55:48 -0400
Received: from [199.232.76.173] (port=42709 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K8ra6-0001hE-P6
	for grub-devel@gnu.org; Wed, 18 Jun 2008 02:55:46 -0400
Received: from ti-out-0910.google.com ([209.85.142.189]:59636)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1K8ra6-0006oh-0j
	for grub-devel@gnu.org; Wed, 18 Jun 2008 02:55:46 -0400
Received: by ti-out-0910.google.com with SMTP id u5so71029tia.10
	for <grub-devel@gnu.org>; Tue, 17 Jun 2008 23:55:44 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=v4yiooJKzznbo6IPrtj6TTt9OQzKRdvHhpGzXXE4wSA=;
	b=F930HgiFKKg+PmOL3bemicgmMyQqSgAgLt4GenmBSTzgupriKSb/GQtrpLYJ+Un8jx
	Stxt9nIZcTeUSH+GddhawEx4AzJkWQk8tUix4/cvv5aQsriq57L5ti+Ad0smjAeQuCdh
	jNDKfD7eKQog1fRJsDj0O4+SQ9X1xjE2CnTeo=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=Zch/rpjA/l6aZEWe2hmg1tIbndL8a7mQT1Ys47UXYczRsSbcx7bYWO8RjLEVoiBmFr
	lIeS7GFzcmHyOADEey4IvT66TORwAIB2lu/XfbWvEhrgQC1WvFkpzlsRPGhiFAINeVF7
	ANjkAwae8vZ1FKQYma+uCM6uTAkiolqJeK0jM=
Received: by 10.110.109.12 with SMTP id h12mr137770tic.51.1213772144187;
	Tue, 17 Jun 2008 23:55:44 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Tue, 17 Jun 2008 23:55:44 -0700 (PDT)
Message-ID: <ca0f59980806172355r7baa70cbk606c91d4810b4302@mail.gmail.com>
Date: Wed, 18 Jun 2008 14:55:44 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <1213760967.2940.8.camel@rd>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: base64
Content-Disposition: inline
References: <20080615174819.GA3506@thorin>
	<ca0f59980806161903y63a30b6m7e56da1fd367bfb3@mail.gmail.com>
	<1213670869.6330.12.camel@localhost>
	<ca0f59980806162006ocace82cw47f264945d56bc22@mail.gmail.com>
	<1213713543.6330.24.camel@localhost>
	<ca0f59980806170752i1a809977qf0053f112ec4e780@mail.gmail.com>
	<1213723385.6330.35.camel@localhost>
	<ca0f59980806171035j60abc0cesd5be7f44a765542f@mail.gmail.com>
	<1213758847.6330.59.camel@localhost> <1213760967.2940.8.camel@rd>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [RFC] split floppy support off biosdisk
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
X-List-Received-Date: Wed, 18 Jun 2008 06:55:48 -0000

T24gV2VkLCBKdW4gMTgsIDIwMDggYXQgMTE6NDkgQU0sIFBhdmVsIFJvc2tpbiA8cHJvc2tpQGdu
dS5vcmc+IHdyb3RlOgo+IE9uIFdlZCwgMjAwOC0wNi0xOCBhdCAwNToxNCArMDIwMCwgSmF2aWVy
IE1hcnTDrW4gd3JvdGU6Cj4KPj4gT1JJR0lOQUwgRklMRTogL2Jvb3QvZ3J1Yi9jb3JlLmltZyAo
Mjg0NDkgYnl0ZXMgaW4gVWJ1bnR1IEhhcmR5IGRlZmF1bHQpCj4KPiBUaGF0J3MgYW4gYWxyZWFk
eSBjb21wcmVzc2VkIGZpbGUhICBQbGVhc2Ugc2VlIG15IHBvc3RzIGluIHRoZSB0aHJlYWQuCj4g
V2Ugc2hvdWxkIGJlIHRlc3RpbmcgY29tcHJlc3Npb24gb24gdGhlIGRhdGEgd2UgYXJlIGFjdHVh
bGx5Cj4gY29tcHJlc3NpbmcuCj4KPiBUaGF0J3Mgd2hhdCBJJ20gZ2V0dGluZyB3aXRoIGRlZmF1
bHQgY29tcHJlc3Npb24gc2V0dGluZ3M6Cj4KPiA0NDM3MiBpbWFnZQo+IO+7vzMxMTk1IGltYWdl
Lmx6bwo+IDI0MzIxIGltYWdlLmd6Cj4g77u/MjQxMzAgaW1hZ2UuYnoyCj4gMjE4NTggaW1hZ2Uu
bHptYQo+Cj4gVGhlIGltYWdlIHdhcyBtYWRlIGJ5IGFkZGluZyBmb3BlbigpLCBmd3JpdGUoKSBh
bmQgZmNsb3NlKCkgYmVmb3JlCj4gbHpvMXhfOTk5X2NvbXByZXNzKCkgaW4gZ3J1Yi1ta2ltYWdl
LmMsIGNvbXBpbGluZywgaW5zdGFsbGluZyBHUlVCIGFuZAo+IHJ1bm5pbmcgImdydWItaW5zdGFs
bCAvZGV2L3NkYSIKPgo+IFRoZSBpbWFnZSBpcyBhdHRhY2hlZC4KCkhpLAoKWW91IGNhbiB0cnkg
Um9iZXJ0J3MgY2FzZToKCmdydWItbWtpbWFnZSAtZCAuIC1vIGNvcmUuaW1nIHBjIGV4dDIgbHZt
IHJhaWQKClRoZSB1bmNvbXByZXNzZWQgcGFydCBuZWVkIHRvIGJlIGFkZGVkIGFzIHdlbGwsIHdo
aWNoIGlzIDEyODAgYnl0ZS4KCk15IGNvbmNlcm4gYWJvdXQgb3RoZXIgY29tcHJlc3Npb24gaXMg
dGhhdCBldmVuIGlmIHNwYWNlIHByb2JsZW0gY2FuCmJlIGZpeGVkIG5vdywgYnV0IHRoZSBsaW1p
dCBpcyBub3QgZmFyIGF3YXksIHNvIHdlIG1heSBoYXZlIHRvIHdvcnJ5CmFib3V0IGl0IGFnYWlu
IHdoZW4gbmV3IGNvZGUgaXMgYWRkZWQsIGx6bWEgY291bGQgYmUgYSB3YXkgdG8gc29sdmUKdGhp
cyBvbmNlIGFuZCBmb3IgYWxsLgoKLS0gCkJlYW4K


