Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JrziV-00061m-80
	for mharc-grub-devel@gnu.org; Fri, 02 May 2008 14:10:43 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JrziT-00061T-Rn
	for grub-devel@gnu.org; Fri, 02 May 2008 14:10:41 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JrziS-000612-4I
	for grub-devel@gnu.org; Fri, 02 May 2008 14:10:41 -0400
Received: from [199.232.76.173] (port=54448 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JrziS-00060z-0x
	for grub-devel@gnu.org; Fri, 02 May 2008 14:10:40 -0400
Received: from ug-out-1314.google.com ([66.249.92.175])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <alon.barlev@gmail.com>) id 1JrziR-0001fz-Lc
	for grub-devel@gnu.org; Fri, 02 May 2008 14:10:39 -0400
Received: by ug-out-1314.google.com with SMTP id a2so104638ugf.48
	for <grub-devel@gnu.org>; Fri, 02 May 2008 11:10:36 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=MW685O37dHUVB5GJrdjTwEgQCFqad3YjNNOYTCX0Wus=;
	b=cv0YAkD8o92AVCmZxr4sIDmP7/T9Y1mjQJmINOyLPb6NZ9GFjyIthet3wzddZJzmEiMmBhGpMPoeoqDYTGjSLN70pWWR/hrwe3gk71omcZGd3zfLfFuZEIq9qndTNKN+0eR9+wChOVvoog7oIVLCIMQWr2GjA8fCKvL33lSPZks=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=AmSzLq0GruzdM/xYPjRd2/aUcNbZj1zFUe3d6A5DUfMfpALu13mWg1KaoNFeIhHXr2i59xBcay8VErRwwQkZiZmWbMxF1fFcVYJe0J9NDxABS8D2MfnBAzdT217tl3gV5QmOCzIJM+6FK5d4OZ3eaKcYjCegaSHNk39ojdNMifQ=
Received: by 10.66.221.6 with SMTP id t6mr300640ugg.0.1209751836789;
	Fri, 02 May 2008 11:10:36 -0700 (PDT)
Received: by 10.66.225.9 with HTTP; Fri, 2 May 2008 11:10:36 -0700 (PDT)
Message-ID: <9e0cf0bf0805021110j678dd775qa9ad3de7a4974ff6@mail.gmail.com>
Date: Fri, 2 May 2008 21:10:36 +0300
From: "Alon Bar-Lev" <alon.barlev@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <481B57CB.5080702@nic.fi>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: base64
Content-Disposition: inline
References: <200805021936.02614.alon.barlev@gmail.com>
	<481B4673.8060701@nic.fi>
	<9e0cf0bf0805020959xc8bbd57u889988bc2a2111ca@mail.gmail.com>
	<481B4A3A.5020305@nic.fi>
	<9e0cf0bf0805021017m40aad2ffk954ce2f5a6a475f4@mail.gmail.com>
	<481B57CB.5080702@nic.fi>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH/DRAFT] Support linux boot protocol >= 2.02 long
	command-lines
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
X-List-Received-Date: Fri, 02 May 2008 18:10:42 -0000

T24gNS8yLzA4LCBWZXNhIErDpMOkc2tlbMOkaW5lbiA8Y2hhYWNAbmljLmZpPiB3cm90ZToKPiAg
SSBqdXN0IGJ1aWx0IGN1cnJlbnQgQ1ZTIGFuZCB0cmllZCBpdCB3aXRoIG15IG9sZCBzY3JpcHRz
LiBEaWRuJ3QgaW5zdGFsbAo+IGl0IHRvIC9kZXYvaGRhIGFzIGNhbm5vdCB0ZXN0IGl0IHdpdGhv
dXQgcmVpbnN0YWxsIDspLi4uIGJ1dCBtYWRlIGNvcmUuaW1nCj4gd2l0aCBtb2R1bGVzOiBjaGFp
biBmYXQgYmlvc2Rpc2suIEluc3RhbGxlZCBpdCB0byBmbG9wcHkgYW5kIHRoZW4gYm9vdGVkCj4g
dGhhdCBmbG9wcHkgaW4gdm13YXJlIGRlc2t0b3AgNS41LjQuCgpJIHVzZSBncnViLTEuOTYsIHNo
b3VsZCBJIHVzZSBDVlMuCkFueXdheSwgSSBuZWVkIGV4dDIgdG8gbWFrZSBpdCB3b3JrLi4uCgo+
ICBJIGNhbiBwcm92aWRlIHRoaXMgdGVzdCBmbG9wcHkgaWYgeW91IHdhbnQgdG8gdGVzdCBpdCBv
dXQ/CgpTdXJlLiBCdXQgcGxlYXMgYWRkIGV4dDIgc28gaXQgd2lsbCBiZSB1c2FibGUuCgo+ICBp
bnNtb2QgcGNpCj4gIGluc21vZCBsc3BjaQo+ICBsc3BjaQo+CgpJIGFkZGVkIHRoaXMgdG8gdGhl
IC0tbW9kdWxlcyBhdCBncnViLWluc3RhbGwsIEkgY2FuIHNlZSBpdCBpcyBsb2FkZWQKdXNpbmcg
bHNtb2QsIGJ1dCBubyBjb21tYW5kLgoKQWxvbi4K


