Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MVWGY-0006xz-HW
	for mharc-grub-devel@gnu.org; Mon, 27 Jul 2009 15:53:46 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MVWGW-0006v6-3b
	for grub-devel@gnu.org; Mon, 27 Jul 2009 15:53:44 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MVWGR-0006n7-Ch
	for grub-devel@gnu.org; Mon, 27 Jul 2009 15:53:43 -0400
Received: from [199.232.76.173] (port=53919 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43)
	id 1MVWGM-0006bh-JH; Mon, 27 Jul 2009 15:53:34 -0400
Received: from mx20.gnu.org ([199.232.41.8]:52977)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <phcoder@gmail.com>)
	id 1MVWGL-00050c-EW; Mon, 27 Jul 2009 15:53:34 -0400
Received: from mail-fx0-f213.google.com ([209.85.220.213])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>)
	id 1MVWGJ-0001zJ-Al; Mon, 27 Jul 2009 15:53:31 -0400
Received: by fxm9 with SMTP id 9so806536fxm.42
	for <multiple recipients>; Mon, 27 Jul 2009 12:53:29 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=1+p4T6af4cUU81QRah5/57aGimEdHAlrauciSTSjLbE=;
	b=xpRL+wZiEkQLulVU/OE7yi/Q8xhNNIYQ1Q8dZs49TzeiYaNDTFzQ82lzdcSGu5RVlh
	KHgOp8RGq5HUkcvtiZWaWknmO9uBIkXbDN2hB0WsNFglQOKus+0Mgj+7ZIg/CtMCulbQ
	f8K8Rosh8tPlAOUQvDiQ3doV+dz0Ofq6P3J0M=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=FRUBVp4kttqqHCZ4gRakQazlf0yBkmwRXS53kY59RWF2Agqhum3WWeUbWnzDFrzpnP
	twx0QWwfrbTJ0w6IgLBGrMKGIS0H1MpDMUMRMb/0EPjM0L3Q8XxKdjUFPKH0QxkiaCZr
	39aZHYfqqKOg6DE3pSske/wY7JrQwAzVrSlq4=
MIME-Version: 1.0
Received: by 10.204.113.12 with SMTP id y12mr3426968bkp.214.1248724409135; 
	Mon, 27 Jul 2009 12:53:29 -0700 (PDT)
In-Reply-To: <20090724-191329.sv10859.52697@savannah.gnu.org>
References: <20090724-191329.sv10859.52697@savannah.gnu.org>
Date: Mon, 27 Jul 2009 21:53:29 +0200
Message-ID: <d7ead6de0907271253o4aaf088dq4b5a77f8c13f1f50@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: bug-grub@gnu.org, The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary=001636c5a342d4333a046fb54e95
X-Detected-Operating-System: by mx20.gnu.org: GNU/Linux 2.6 (newer, 2)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6,
	seldom 2.4 (older, 4)
Cc: 
Subject: Re: [bug #27100] [REGRESSION] multiboot can't load freeldr.sys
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
X-List-Received-Date: Mon, 27 Jul 2009 19:53:44 -0000

--001636c5a342d4333a046fb54e95
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

On Fri, Jul 24, 2009 at 7:13 PM, Robert Millan<INVALID.NOREPLY@gnu.org> wro=
te:
>
> URL:
> =A0<http://savannah.gnu.org/bugs/?27100>
>
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 Summary: [REGRESSION] multiboot can't loa=
d freeldr.sys
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 Project: GNU GRUB
> =A0 =A0 =A0 =A0 =A0 =A0Submitted by: robertmh
> =A0 =A0 =A0 =A0 =A0 =A0Submitted on: Fri Jul 24 19:13:29 2009
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0Category: Booting
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0Severity: Major
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0Priority: 5 - Normal
> =A0 =A0 =A0 =A0 =A0 =A0 =A0Item Group: Software Error
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0Status: None
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 Privacy: Public
> =A0 =A0 =A0 =A0 =A0 =A0 Assigned to: None
> =A0 =A0 =A0 =A0 Originator Name:
> =A0 =A0 =A0 =A0Originator Email:
> =A0 =A0 =A0 =A0 =A0 =A0 Open/Closed: Open
> =A0 =A0 =A0 =A0 Discussion Lock: Any
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 Release: trunk
> =A0 =A0 =A0 =A0 Reproducibility: Every Time
> =A0 =A0 =A0 =A0 Planned Release:
>
> =A0 =A0_______________________________________________________
>
> Details:
>
> Starting with r1760 (the commit that introduced payload relocation), the
> multiboot loader fails to load freeldr.sys (a Multiboot-aout bootloader
> included with ReactOS).
>
> This could be an indication that Multiboot-aout in general is not working=
, or
> a bug in freeldr.sys (assumption about MBI location).
>
>
>
>
>
> =A0 =A0_______________________________________________________
>
> Reply to this item at:
>
> =A0<http://savannah.gnu.org/bugs/?27100>
>
> _______________________________________________
> =A0Message sent via/by Savannah
> =A0http://savannah.gnu.org/
>
>
>
> _______________________________________________
> Bug-grub mailing list
> Bug-grub@gnu.org
> http://lists.gnu.org/mailman/listinfo/bug-grub
>



--=20
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git

--001636c5a342d4333a046fb54e95
Content-Type: text/plain; charset=US-ASCII; name="react.diff"
Content-Disposition: attachment; filename="react.diff"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_fxnlxyc30

ZGlmZiAtLWdpdCBhL0NoYW5nZUxvZyBiL0NoYW5nZUxvZwppbmRleCA3NTJiZGU4Li5iYjhhZmYz
IDEwMDY0NAotLS0gYS9DaGFuZ2VMb2cKKysrIGIvQ2hhbmdlTG9nCkBAIC0xLDMgKzEsOSBAQAor
MjAwOS0wNy0yNyAgVmxhZGltaXIgU2VyYmluZW5rbyAgPHBoY29kZXJAZ21haWwuY29tPgorCisJ
KiBsb2FkZXIvaTM4Ni9tdWx0aWJvb3RfaGVscGVyLlMgKGdydWJfbXVsdGlib290X2JhY2t3YXJk
X3JlbG9jYXRvcik6CisJQ2xlYXIgZGlyZWN0aW9uIGZsYWcgYmVmb3JlIGp1bXBpbmcgdG8gT1Mu
CisJKGdydWJfbXVsdGlib290Ml9yZWFsX2Jvb3QpOiBMaWtld2lzZS4KKwogMjAwOS0wNy0yNSAg
RmVsaXggWmllbGNrZSAgPGZ6aWVsY2tlQHotNTEuZGU+CiAKIAkqIGtlcm4vZmlsZS5jIChncnVi
X2ZpbGVfb3Blbik6IFJldmVydCB0byBwcmV2aW91cyBjaGVjayB3aXRoCmRpZmYgLS1naXQgYS9s
b2FkZXIvaTM4Ni9tdWx0aWJvb3RfaGVscGVyLlMgYi9sb2FkZXIvaTM4Ni9tdWx0aWJvb3RfaGVs
cGVyLlMKaW5kZXggZDc1MzlmMS4uZDEwOTQ1OCAxMDA2NDQKLS0tIGEvbG9hZGVyL2kzODYvbXVs
dGlib290X2hlbHBlci5TCisrKyBiL2xvYWRlci9pMzg2L211bHRpYm9vdF9oZWxwZXIuUwpAQCAt
NzEsNiArNzEsNyBAQCBWQVJJQUJMRShncnViX211bHRpYm9vdF9iYWNrd2FyZF9yZWxvY2F0b3Ip
CiAJcmVwCiAJbW92c2IKIAorCWNsZAogCWptcAkqJWVkeAogVkFSSUFCTEUoZ3J1Yl9tdWx0aWJv
b3RfYmFja3dhcmRfcmVsb2NhdG9yX2VuZCkKIApAQCAtMTEyLDQgKzExMyw2IEBAIEZVTkNUSU9O
KGdydWJfbXVsdGlib290Ml9yZWFsX2Jvb3QpCiAgICAgICAgIC8qIE1vdmUgdGhlIG1hZ2ljIHZh
bHVlIGludG8gZWF4IGFuZCBqdW1wIHRvIHRoZSBrZXJuZWwuICAqLwogICAgICAgICBtb3ZsICAg
ICRNVUxUSUJPT1QyX0JPT1RMT0FERVJfTUFHSUMsJWVheAogICAgICAgICBwb3BsICAgICVlY3gK
KworICAgICAgICBjbGQKICAgICAgICAgam1wICAgICAqJWVjeAo=
--001636c5a342d4333a046fb54e95--


