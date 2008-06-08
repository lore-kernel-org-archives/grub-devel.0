Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K5OnS-00085O-8q
	for mharc-grub-devel@gnu.org; Sun, 08 Jun 2008 13:35:14 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K5OnR-00083g-3R
	for grub-devel@gnu.org; Sun, 08 Jun 2008 13:35:13 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K5OnP-00080T-A0
	for grub-devel@gnu.org; Sun, 08 Jun 2008 13:35:12 -0400
Received: from [199.232.76.173] (port=57734 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K5OnP-00080C-3t
	for grub-devel@gnu.org; Sun, 08 Jun 2008 13:35:11 -0400
Received: from ti-out-0910.google.com ([209.85.142.187]:40228)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1K5OnN-0006vB-3O
	for grub-devel@gnu.org; Sun, 08 Jun 2008 13:35:10 -0400
Received: by ti-out-0910.google.com with SMTP id u5so507313tia.10
	for <grub-devel@gnu.org>; Sun, 08 Jun 2008 10:35:02 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=g22987oIcvDk6wJIvh9NCgMDB8VI6JHDc1e0DqPHXcE=;
	b=qtA9vVoH0iJvRDbHqAdY9xV1KHvYgBvmKKi+XUWYvYSUQHO04r3ZjqHGcvdHdrp+Xp
	h4Kd/oGo3Z/uPo2FSClZA+2vory8qSeVA6a6ZYmcXoHzvplj4F7A0SQXokCwoUILDAPa
	QuTszzy9tLPi3fbzYYWDp6GE3ktwMlCXEVRF0=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=ww0qsu5KSPp1nbJpzr1I3qM2e6O1NkBGtAB3fi+R8kOe/6kLh/fFoogWhZpSu0sdp1
	1EEVkcC6v6yZxZ+a9a/fQZQT6WJLurK8sU538jGnBkzRu6WmIcYryiuOiL35Mxbqp2L+
	0+8dURBv8wL5EU9tiCSApiqXqRFlyzuapRF1g=
Received: by 10.110.84.2 with SMTP id h2mr567548tib.47.1212946501935;
	Sun, 08 Jun 2008 10:35:01 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Sun, 8 Jun 2008 10:35:01 -0700 (PDT)
Message-ID: <ca0f59980806081035t66eeffa7tbd6c55fb933712ca@mail.gmail.com>
Date: Mon, 9 Jun 2008 01:35:01 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <484C1429.4090803@nic.fi>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
References: <ca0f59980806071138s51f4ffb3hf1526c7f244c0311@mail.gmail.com>
	<ca0f59980806081008u2c30c544n62ef9d26b878504f@mail.gmail.com>
	<484C1429.4090803@nic.fi>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: Can we get video card information in EFI environment ?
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
X-List-Received-Date: Sun, 08 Jun 2008 17:35:13 -0000

On Mon, Jun 9, 2008 at 1:17 AM, Vesa J=E4=E4skel=E4inen <chaac@nic.fi> wrot=
e:
> Bean wrote:
>>
>> BTW, you need to remove the udev start script from /etc/rcS.d,
>> otherwise the screen would scramble again. I believe the cause is
>> agppart. Fame buffer of EFI is a little strange, the line length is
>> not equal to width * 4, for example, my macbook:
>>
>> width: 1280
>> depth: 32
>> line length: 8192
>
> This is quite normal and can change from card to card. So thats the reaso=
n
> you ask for line length from VBE/HW.
>
>> So there is some invisible space after the screen boundary. But in
>> bios emulation mode, the length is exactly width * 4. I think the
>> driver should take this into account, or reconfigure the video
>> hardware to use the new line length. (Anyone know how to do it ?)
>
> GRUB 2 VBE driver already should work nicely with this (assuming VBE is
> available). If you are planning to do EFI driver then you just use its AP=
I
> to do blitting. Writing driver for EFI should be rather easy if I remembe=
r
> correctly its interface. Can't write that driver myself unless someone wa=
nts
> to provide me environment to do the coding.

Hi,

I think the vbe driver need to call bios, is there a way to do it directly =
?

EFI have uga draw protocol that can do bitblt, but they don't have a
method to query low level information like frame buffer address and
line length easily.

--=20
Bean


