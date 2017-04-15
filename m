Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1czMHf-0004Cc-SD
	for mharc-grub-devel@gnu.org; Sat, 15 Apr 2017 07:54:31 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:41281)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mat628@protonmail.com>) id 1czMHd-0004C2-4w
	for grub-devel@gnu.org; Sat, 15 Apr 2017 07:54:30 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <mat628@protonmail.com>) id 1czMHa-0004JN-3J
	for grub-devel@gnu.org; Sat, 15 Apr 2017 07:54:29 -0400
Received: from mail3.protonmail.ch ([185.70.40.25]:21437)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <mat628@protonmail.com>)
	id 1czMHZ-0004J9-Jr
	for grub-devel@gnu.org; Sat, 15 Apr 2017 07:54:26 -0400
Date: Sat, 15 Apr 2017 07:54:17 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=default; t=1492257262;
	bh=I9U0xHQs2SHAdNMrw1mteqUEklZCh6X8nzRnE3VZyro=;
	h=To:From:Reply-To:Subject:In-Reply-To:References:Feedback-ID:From;
	b=hyij2prOXAPWISbSlujcTFdBwq+z429fvex5Riwwc8OWLBKHb4a2Emr8ou8QK0fD7
	GljIMPLaRgg53Rrow1QlRIv3Qw6AruymuFFvMTXBuPoemP6pq0uvwIxDcFbIH6N89/
	yR6i7VO+zMn08R4X1xxAfGDQtH95Nb3EbQYb+W6o=
To: The development of GNU GRUB <grub-devel@gnu.org>
From: Mat628 <mat628@protonmail.com>
Reply-To: Mat628 <mat628@protonmail.com>
Subject: Re: Support for search by disk id module
Message-ID: <Nx-bBBAA3coY2jsPp7Q6cVAVi7hcYtfgbb1l7bHf7gMILSQGRpiW03UG5vgwXYvp1vJwLIqIaOkQ2SqHjH4H9J3F_RFveiB_TQfhuc7GbJ4=@protonmail.com>
In-Reply-To: <CAEaD8JP1Rgm+_3Z6AD2B+vj+2MV9ndjxovijDi5Z+z9SC+A3EQ@mail.gmail.com>
References: <7x2E7Enw9wkilxMD6FwVNb3TiLsX1pyyVtpr1RneBvfyNYokTJDktwHaa-8emGHsIkpLA2XsTxayMG5w05TDui1cY3TjQhc9os-_4kNbqc0=@protonmail.com>
	<579d86e5-328b-d6a4-be82-7a85d07c408d@gmail.com>
	<1rgXSGE-RNMpBC3hmgI3Wgz-suJglz3d2aMl3lEYOcPsz5t9nOiHqgDGcMsWwY0IRySjwLtEfu4v5w6cAb6DGHWwYbLCPty85gl-lbkMRXs=@protonmail.com>
	<CAEaD8JP1Rgm+_3Z6AD2B+vj+2MV9ndjxovijDi5Z+z9SC+A3EQ@mail.gmail.com>
Feedback-ID: OBFzOOUY5MIDQtIqff-brRH7ohkfVDXpy0t6nL8CBxs2gTwkbLj-JLABrcOD1XfWaN7OJ86ofzU-fgM2NoIGKw==:Ext:ProtonMail
MIME-Version: 1.0
Content-Type: multipart/alternative;
	boundary="b1_1523d6885bc82f8e0808d771f7dce150"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic] [fuzzy]
X-Received-From: 185.70.40.25
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sat, 15 Apr 2017 11:54:30 -0000

This is a multi-part message in MIME format.

--b1_1523d6885bc82f8e0808d771f7dce150
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: base64

Tm8uIE5hdGl2ZWRpc2sgc29sdmVzIHNvbWUgdmVyeSBzcGVjaWZpYyBwcm9ibGVtcy4gSXQncyBu
b3QgZm9yIGdlbmVyYWwgdXNlCk9rYXkgdGhlIHJlYXNvbiBJIHdhcyBhc2tpbmcgaXMgdG8gaGVs
cCBzb2x2ZSB0aGUgcHJvYmxlbSBvZiByZWxpYWJseSBmaW5kaW5nIHRoZSBjb3JyZWN0IGRldmlj
ZSBmb3IgYSBMVUtTIGRldmljZSB3aXRoIGRldGFjaGVkIGhlYWRlci4gSSBwcmV2aW91c2x5IHdy
b3RlIGEgc2VhcmNoIGJ5IGRpc2svcGFydCBVVUlEL0dVSUQgbW9kdWxlIHdoaWNoIHJldHVybmVk
IHRoZSBkZXZpY2Ugd2hlbiBnaXZlbiB0aGUgZGlzay9wYXJ0IFVVSUQvR1VJRCBmb3IgZWl0aGVy
IGFuICdNU0RPUycgb3IgJ0dQVCcgdHlwZSBwYXJ0aXRpb24gb3IgYSAnYmlvc2Rpc2snIG9yICdl
ZmlkaXNrJyB3aXRoIHRoZSBwYXJ0aXRpb24gdHlwZXMgcmVzcGVjdGZ1bGx5LgoKSSBub3cgaGF2
ZSBhIHdvcmtpbmcgc2VhcmNoIGJ5IGRpc2sgaWQgbW9kdWxlIGZvciBhbiAnYXRhJyBvciAndXNi
JyBkaXNrIHRoYXQgd2lsbCByZXR1cm4gdGhlIGRldmljZSB3aGVuIGdpdmVuIHRoZSBkaXNrIGlk
LiBJIHdhcyBhbHNvIGFibGUgdG8gYWRkIHRoZXNlIGNvbW1hbmRzIGRpcmVjdGx5IHRvIGNyeXB0
b2Rpc2suIEFuZCBoYXZlIHN1Y2Nlc3NmdWxseSBiZWVuIGFibGUgdG8gbW91bnQgdXNpbmcKCmlu
c21vZCBuYXRpdmVkaXNrCmNyeXB0b21vdW50IC0tZGlza2lkIGF0YS1TVDQyNDQzMzQzRFJfNkdF
MjNZMDktcGFydDEKCklmIHRoZSB1c2VyIGhhcyBhIExVS1MgZGV2aWNlIHdpdGggYSBkZXRhY2hl
ZCBoZWFkZXIgb3IgcGxhaW4gZG0tY3J5cHQgZGV2aWNlIHdvdWxkIHlvdSBjb25zaWRlciB0aGF0
IHRvIGJlIG1vcmUgb2YgYSBzcGVjaWZpYyB1c2UgY2FzZT8=


--b1_1523d6885bc82f8e0808d771f7dce150
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: base64

PGRpdj48YnI+PC9kaXY+PGJsb2NrcXVvdGUgdHlwZT0iY2l0ZSIgY2xhc3M9InByb3Rvbm1haWxf
cXVvdGUiPjxkaXY+Tm8uIE5hdGl2ZWRpc2sgc29sdmVzIHNvbWUgdmVyeSBzcGVjaWZpYyBwcm9i
bGVtcy4gSXQncyBub3QgZm9yIGdlbmVyYWwgdXNlPGJyPjwvZGl2PjwvYmxvY2txdW90ZT48ZGl2
Pk9rYXkgdGhlIHJlYXNvbiBJIHdhcyBhc2tpbmcgaXMgdG8gaGVscCBzb2x2ZSB0aGUgcHJvYmxl
bSBvZiByZWxpYWJseSBmaW5kaW5nIHRoZSBjb3JyZWN0IGRldmljZSBmb3IgYSBMVUtTIGRldmlj
ZSB3aXRoIGRldGFjaGVkIGhlYWRlci4gSSBwcmV2aW91c2x5IHdyb3RlIGEgc2VhcmNoIGJ5IGRp
c2svcGFydCBVVUlEL0dVSUQgbW9kdWxlIHdoaWNoIHJldHVybmVkIHRoZSBkZXZpY2Ugd2hlbiBn
aXZlbiB0aGUgZGlzay9wYXJ0IFVVSUQvR1VJRCBmb3IgZWl0aGVyIGFuICdNU0RPUycgb3IgJ0dQ
VCcgdHlwZSBwYXJ0aXRpb24gb3ImbmJzcDsgYSAnYmlvc2Rpc2snIG9yICdlZmlkaXNrJyZuYnNw
OyB3aXRoIHRoZSBwYXJ0aXRpb24gdHlwZXMgcmVzcGVjdGZ1bGx5LiA8YnI+PC9kaXY+PGRpdj48
YnI+PC9kaXY+PGRpdj5JIG5vdyBoYXZlIGEgd29ya2luZyBzZWFyY2ggYnkgZGlzayBpZCBtb2R1
bGUgZm9yIGFuICdhdGEnIG9yICd1c2InIGRpc2sgdGhhdCB3aWxsIHJldHVybiB0aGUgZGV2aWNl
IHdoZW4gZ2l2ZW4gdGhlIGRpc2sgaWQuIEkgd2FzIGFsc28gYWJsZSB0byBhZGQgdGhlc2UgY29t
bWFuZHMgZGlyZWN0bHkgdG8gY3J5cHRvZGlzay4gQW5kIGhhdmUgc3VjY2Vzc2Z1bGx5IGJlZW4g
YWJsZSB0byBtb3VudCB1c2luZyA8YnI+PC9kaXY+PGRpdj48YnI+PC9kaXY+PGRpdj5pbnNtb2Qg
bmF0aXZlZGlzazxicj48L2Rpdj48ZGl2PmNyeXB0b21vdW50IC0tZGlza2lkIGF0YS1TVDQyNDQz
MzQzRFJfNkdFMjNZMDktcGFydDE8YnI+PC9kaXY+PGRpdj48YnI+PC9kaXY+PGRpdj5JZiB0aGUg
dXNlciBoYXMgYSBMVUtTIGRldmljZSB3aXRoIGEgZGV0YWNoZWQgaGVhZGVyIG9yIHBsYWluIGRt
LWNyeXB0IGRldmljZSB3b3VsZCB5b3UgY29uc2lkZXIgdGhhdCB0byBiZSBtb3JlIG9mIGEgc3Bl
Y2lmaWMgdXNlIGNhc2U/IDxicj48L2Rpdj4=



--b1_1523d6885bc82f8e0808d771f7dce150--


