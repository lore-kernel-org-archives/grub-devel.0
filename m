Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fVh5A-00050i-Kd
	for mharc-grub-devel@gnu.org; Wed, 20 Jun 2018 13:39:48 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:44735)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fernandogaifen@pcclinic.pt>) id 1fVh58-0004zb-L3
	for grub-devel@gnu.org; Wed, 20 Jun 2018 13:39:47 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <fernandogaifen@pcclinic.pt>) id 1fVh54-00019o-1d
	for grub-devel@gnu.org; Wed, 20 Jun 2018 13:39:46 -0400
Received: from sv01.pcclinic.pt ([109.71.41.162]:41356)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <fernandogaifen@pcclinic.pt>)
	id 1fVh53-000164-MS
	for grub-devel@gnu.org; Wed, 20 Jun 2018 13:39:41 -0400
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=pcclinic.pt
	; s=default;
	h=Content-Transfer-Encoding:Content-Type:MIME-Version:To:From:
	References:Message-ID:Subject:Date:Sender:Reply-To:Cc:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:In-Reply-To:List-Id:List-Help:List-Unsubscribe:
	List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=HppgzLHnCZp74hA1Ri6TH42lj03+IyvkSnuP5A0Uk0k=;
	b=oE+X0TFYhMavIJpRdZLzEe4yUh
	ef00Gr23inhxGLuO9zb1H1M+UTtewBXXzydGHuB9OAEaCalLiSnEWFmQbUrEC3mTbH3HTby/1gMyy
	TfrPUFd4yA6Hip9Ni5opKjjfOUUTh7oGmVaE/nKLYnB6YUwCB041W7mfpXdTng3A79ZM=; 
Received: from [83.223.226.60] (port=30825 helo=[10.4.29.27])
	by sv01.pcclinic.pt with esmtpa (Exim 4.91)
	(envelope-from <fernandogaifen@pcclinic.pt>)
	id 1fVh4x-0000VO-2x; Wed, 20 Jun 2018 18:39:35 +0100
Date: Wed, 20 Jun 2018 18:39:33 +0100
Subject: Re.: Grub2 EFI: compatibility with wimboot
X-Priority: 3
Message-ID: <-cbat8o-epyfnhnhsfy5hwmpyul38zb97lwq1-ro68ko-7nx1si3dkfhz-53aoty-xxkgrovf733w-ug6eb0-upxx3y3go3hs-ie8orlpuv7ramgpd-iipw7t5cvpre-iumte1-2aosz8-1e17rdnilog9.1529516373889@email.android.com>
References: <001001d3fcfa$a3abb880$eb032980$@gmx.de>
	<20180615120737.GA17811@router-fw-old.local.net-space.pl>
	<005101d404cc$5284c760$f78e5620$@gmx.de>
	<20180620104135.GC4455@router-fw-old.local.net-space.pl>
	<000101d408ab$3052f580$90f8e080$@gmx.de>
From: "fernandogaifen@pcclinic.pt" <fernandogaifen@pcclinic.pt>
To: The development of GNU GRUB <grub-devel@gnu.org>, 'Daniel Kiper'
	<dkiper@net-space.pl>
MIME-Version: 1.0
Content-Type: text/html; charset=utf-8
Content-Transfer-Encoding: base64
X-AntiAbuse: This header was added to track abuse,
	please include it with any abuse report
X-AntiAbuse: Primary Hostname - sv01.pcclinic.pt
X-AntiAbuse: Original Domain - gnu.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - pcclinic.pt
X-Get-Message-Sender-Via: sv01.pcclinic.pt: authenticated_id:
	fernandogaifen@pcclinic.pt
X-Authenticated-Sender: sv01.pcclinic.pt: fernandogaifen@pcclinic.pt
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [fuzzy]
X-Received-From: 109.71.41.162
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
X-List-Received-Date: Wed, 20 Jun 2018 17:39:47 -0000

SGF2ZSB5b3UgdHJpZWQgd2l0aCB3aW4gMTA/IFdpbiA3IGhhcyBwcm9ibGVtcyB3aXRoIHJlYWwg
dWVmaSAoZnJvbSB3aW4gOCkuIDxicj48YnI+PGRpdiBjbGFzcz0icXVvdGUiIHN0eWxlPSJsaW5l
LWhlaWdodDogMS41Ij48YnI+PGJyPi0tLS0tLS0tIE1lbnNhZ2VtIG9yaWdpbmFsIC0tLS0tLS0t
PGJyPkFzc3VudG86IEFXOiBHcnViMiBFRkk6IGNvbXBhdGliaWxpdHkgd2l0aCB3aW1ib290PGJy
PkRlOiBqYW1lODhmYW5lQGdteC5kZTxicj5QYXJhOiAnRGFuaWVsIEtpcGVyJyA8ZGtpcGVyQG5l
dC1zcGFjZS5wbD48YnI+Q0M6IGdydWItZGV2ZWxAZ251Lm9yZzxicj48YnI+PGJyIHR5cGU9ImF0
dHJpYnV0aW9uIj48YmxvY2txdW90ZSBjbGFzcz0icXVvdGUiIHN0eWxlPSJtYXJnaW46MCAwIDAg
LjhleDtib3JkZXItbGVmdDoxcHggI2NjYyBzb2xpZDtwYWRkaW5nLWxlZnQ6MWV4Ij5ObyBpdCBp
cyB3aW5kb3dzIFVFRkkgNjRiaXQgb24gYSBVRUZJIDY0Yml0IHBsYXRmb3JtPGJyPml0IGRvZXNu
J3QgbWF0dGVyIGFueXdheSBiZWNhdXNlIGV2ZW4gaWYgSSB0cnkgdG8gYm9vdCBvbmx5IFdpbWJv
b3QgRUZJIGZyb208YnI+R3J1YjIgRUZJIHdpdGhvdXQgcGFyYW1ldGVycyBJIGFsc28gZ2V0IGEg
YmxhY2tzY3JlZW4uPGJyPjxicj5JIG1lYW46PGJyPjxicj5tZW51ZW50cnkgIldpbmRvd3MgNyIg
ezxicj5saW51eCAvYm9vdC93aW1ib290L3dpbWJvb3Q8YnI+IH08YnI+PGJyPkkgY2FuJ3QgZ2V0
IGxpbnV4MTYgdG8gd29yayBpbiBFRkksIGNhbiBJPzxicj48YnI+LS0tLS1VcnNwcsO8bmdsaWNo
ZSBOYWNocmljaHQtLS0tLTxicj5Wb246IERhbmllbCBLaXBlciA8ZGtpcGVyQG5ldC1zcGFjZS5w
bD4gPGJyPkdlc2VuZGV0OiBNaXR0d29jaCwgMjAuIEp1bmkgMjAxOCAxMjo0Mjxicj5BbjogamFt
ZTg4ZmFuZUBnbXguZGU8YnI+Q2M6ICdEYW5pZWwgS2lwZXInIDxka2lwZXJAbmV0LXNwYWNlLnBs
PjsgZ3J1Yi1kZXZlbEBnbnUub3JnPGJyPkJldHJlZmY6IFJlOiBHcnViMiBFRkk6IGNvbXBhdGli
aWxpdHkgd2l0aCB3aW1ib290PGJyPjxicj5PbiBGcmksIEp1biAxNSwgMjAxOCBhdCAwNzoxNDoy
OVBNICswMjAwLCBqYW1lODhmYW5lQGdteC5kZSB3cm90ZTo8YnI+PiBPa2F5LDxicj4+IHdpbWJv
b3Qgd29ya3MgaW4gR3J1YjIgTGVnYWN5IGZvciBleGFtcGxlOjxicj4+PGJyPj4gIyBTdWNjZXNz
ZnVsbHkgYm9vdHM8YnI+PiBtZW51ZW50cnkgIldpbmRvd3MgNyIgezxicj4+IAlzZXQgSVNPcGF0
aD0iL2ltZy93aW5kb3dzXzcuaXNvIjxicj4+IAlsb29wYmFjayBsb29wICQgSVNPcGF0aDxicj4+
IAlsaW51eDE2IC9ib290L3dpbWJvb3Qvd2ltYm9vdDxicj4+IAlpbml0cmQxNiBcPGJyPj4gCQlu
ZXdjOmJvb3RtZ3I6KGxvb3ApL2Jvb3RtZ3IgXDxicj4+IAkJbmV3YzpiY2Q6KGxvb3ApL2Jvb3Qv
YmNkIFw8YnI+PiAJCW5ld2M6Ym9vdC5zZGk6KGxvb3ApL2Jvb3QvYm9vdC5zZGkgXDxicj4+IAkJ
bmV3Yzpib290LndpbToobG9vcCkvc291cmNlcy9ib290LndpbTxicj4+IH08YnI+Pjxicj4+IEJl
Y2F1c2UgSSBjYW4gbm90IHVzZSBsaW51eDE2IGluIEdydWIyIEVGSSwgSSB1c2Ugb25seSBsaW51
eCBidXQgdGhpcyA8YnI+PiBjcmVhdGVzIGEgYmxhY2tzY3JlZW4gKHdpdGggdGhlIGNoYWluaW5n
IGl0IGRvZXMgbm90IHdvcmsgZWl0aGVyKS48YnI+Pjxicj4+IEkgYWxzbyBhc2tlZCB0aGUgZGV2
ZWxvcGVycyBvZiB3aW1ib290IHRoZXkgc2FpZCBncnViMiBjb3VsZCBub3QgbG9hZCA8YnI+PiBF
RkkgYmluYXJ5cyBkaXJlY3RseS48YnI+PiBTbyBJIGFzaywgaXMgdGhhdCB0aGUgY2FzZT88YnI+
Pjxicj4+IFAuUy48YnI+PiBJIGZvdW5kIHRoaXMgbWF5YmUgdGhpcyBoZWxwczo8YnI+PiBodHRw
czovL3N1cGVydXNlci5jb20vcXVlc3Rpb25zLzEwOTM5ODYvYm9vdC13aXRoLXdpbWJvb3QtYS13
aW5kb3dzLXg2PGJyPj4gNC1pbWFnPGJyPj4gZS1vbi11ZWZpLTMyLWJpdHM8YnI+PGJyPldhaXQs
IGFyZSB5b3UgdHJ5aW5nIHRvIHJ1biBXaW5kb3dzIFVFRkkgeDY0IG9uIFVFRkkgeDMyICh0byBi
ZSBwcmVjaXNlPGJyPmlhMzIpIHBsYXRmb3JtPyBJdCBzZWVtcyB0byBtZSB0aGF0IHN1Y2ggY29u
ZmlncyBhcmUgbm90IHN1cHBvcnRlZC48YnI+QWRkaXRpb25hbGx5LCBwYXRocyBhYm92ZSBzaG93
IHRoYXQgeW91IGFyZSB0cnlpbmcgdG8gdXNlIGxlZ2FjeSBCSU9TIHN0dWZmLjxicj5JdCB3aWxs
IG5vdCBydW4gb24gVUVGSSBwbGF0Zm9ybXMuIEkgdGhpbmsgdGhhdCB5b3Ugc2hvdWxkIHVzZSBt
b3JlIG9yIGxlc3M8YnI+c29tZXRoaW5nIGxpa2UgdGhhdCAoKy8tIC9hbWQ2NCBwYXJ0KTo8YnI+
ICAtIC9hbWQ2NC9ib290L2Jvb3Quc2RpLDxicj4gIC0gL2FtZDY0L2VmaS9taWNyb3NvZnQvYm9v
dC9iY2QsPGJyPiAgLSAvYW1kNjQvZWZpL2Jvb3QvYm9vdHg2NC5lZmk8YnI+ICAtIC9hbWQ2NC93
aW5wZS53aW0uPGJyPjxicj5TbywgbW9yZSBvciBsZXNzIHRoZXJlIGlzIGEgY2hhbmNlIHRoYXQg
dGhlIGlzc3VlIGlzIG5vdCByZWxhdGVkIHRvIEdSVUIyLjxicj48YnI+RGFuaWVsPGJyPjxicj48
YnI+X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX188YnI+R3J1
Yi1kZXZlbCBtYWlsaW5nIGxpc3Q8YnI+R3J1Yi1kZXZlbEBnbnUub3JnPGJyPmh0dHBzOi8vbGlz
dHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWw8YnI+PC9ibG9ja3F1b3RlPjwv
ZGl2Pg==


