Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MWIyN-0007iC-Rm
	for mharc-grub-devel@gnu.org; Wed, 29 Jul 2009 19:54:15 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MWIyL-0007hv-Mi
	for grub-devel@gnu.org; Wed, 29 Jul 2009 19:54:13 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MWIyK-0007hj-Ox
	for grub-devel@gnu.org; Wed, 29 Jul 2009 19:54:13 -0400
Received: from [199.232.76.173] (port=57847 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MWIyK-0007hg-Lb
	for grub-devel@gnu.org; Wed, 29 Jul 2009 19:54:12 -0400
Received: from fg-out-1718.google.com ([72.14.220.159]:3139)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <hramrach@gmail.com>) id 1MWIyK-0006WU-2Q
	for grub-devel@gnu.org; Wed, 29 Jul 2009 19:54:12 -0400
Received: by fg-out-1718.google.com with SMTP id l27so960575fgb.7
	for <grub-devel@gnu.org>; Wed, 29 Jul 2009 16:54:10 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:date:x-google-sender-auth:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=c2LzBlAeZC8WC3Q8ixzGrLLRPFTVZeV1j/e9gpT1GG0=;
	b=X82+8XOdURmIqo0Z95VYmjNShs5qeVsQesBzu7MTlIwlnluxdEAU+Gm2o6YVwQrINX
	BOhdi1QhjW+nxM3u+OgG+DoPyG3zhk8zanJq7MfVuomSqphqi9xnT7RmkMYnCARw0r9N
	picYZQpQ+d9OFpqbZ7jNF8EGvxqOLwqkr4CQY=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	b=vRRNH2DxerKhUxZ997gyNfWK5CM+e+b1DKly9V4mC068fuAKw/O1drafuoKSXQIxpl
	jtve4uOi83UPeMyrIsak+fXX8Xf5RSsJaUU0SoXC8CN51KPvX9JtVADm7o3ZjeBwYeYf
	K3upnpVpHM/dl3Y5QREG6yXGD65fgpRrcjfFg=
MIME-Version: 1.0
Sender: hramrach@gmail.com
Received: by 10.86.98.19 with SMTP id v19mr169683fgb.29.1248911650271; Wed, 29 
	Jul 2009 16:54:10 -0700 (PDT)
In-Reply-To: <d7ead6de0907281416h41eab12tc532de9833097f90@mail.gmail.com>
References: <a5d587fb0907241233o770643e5wf1244907aa5ae703@mail.gmail.com>
	<20090725164216.GO12326@thorin>
	<a5d587fb0907251303n2cd8b23cye5cd1408b6868cf9@mail.gmail.com>
	<20090728175758.GF32726@thorin>
	<d7ead6de0907281416h41eab12tc532de9833097f90@mail.gmail.com>
Date: Thu, 30 Jul 2009 01:54:10 +0200
X-Google-Sender-Auth: b609e1d689eb6b3b
Message-ID: <a5d587fb0907291654t753eb9c3r149868a698bfc142@mail.gmail.com>
From: Michal Suchanek <hramrach@centrum.cz>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Rotated menu on EFI?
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
X-List-Received-Date: Wed, 29 Jul 2009 23:54:13 -0000

2009/7/28 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>:
> On Tue, Jul 28, 2009 at 7:57 PM, Robert Millan<rmh@aybabtu.com> wrote:
>> On Sat, Jul 25, 2009 at 10:03:50PM +0200, Michal Suchanek wrote:
>>> 2009/7/25 Robert Millan <rmh@aybabtu.com>:
>>> > On Fri, Jul 24, 2009 at 09:33:45PM +0200, Michal Suchanek wrote:
>>> >> Hello
>>> >>
>>> >> Is there some chance that the grub menu could be drawn rotated on
>>> >> graphical devices like the efi graphics interface?
>>> >
>>> > I'm not sure what you mean by rotation. =C2=A0You mean that arrow key=
s
>>> > navigate back to the top when pressing "down" in the bottom?
>>> >
>>>
>>>
>>> No, I mean that the arrow keys work normally but the menu is drawn
>>> rotated to match the screen orientation.
>>
>> As Vladimir points out, this can eventually work on EFI too, but EFI is
>> lagging behind when it comes to graphical support. =C2=A0In any case, if=
 we
>> really want to support rotation it should be generic.
>>
> Yes. As about where to put it I would say to driver so it can be
> accelerated if it's possible. For non-accelerated targets rotation
> function will be in video_fb.mod

Unfortunately, with the code I have there is no place to put the
rotation other than the driver.

This would mean that every unaccelerated framebuffer driver would have
to duplicate it.

I will have a look at your driver split patch to see if it improves
the situation.

Thanks

Michal


