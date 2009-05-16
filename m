Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1M5FYh-00080Z-G0
	for mharc-grub-devel@gnu.org; Sat, 16 May 2009 04:47:55 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1M5FYf-00080E-J0
	for grub-devel@gnu.org; Sat, 16 May 2009 04:47:53 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1M5FYb-0007zb-6P
	for grub-devel@gnu.org; Sat, 16 May 2009 04:47:53 -0400
Received: from [199.232.76.173] (port=36866 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1M5FYa-0007zY-Sf
	for grub-devel@gnu.org; Sat, 16 May 2009 04:47:48 -0400
Received: from mail-qy0-f116.google.com ([209.85.221.116]:49104)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <forumanarchy@gmail.com>) id 1M5FYa-000470-7e
	for grub-devel@gnu.org; Sat, 16 May 2009 04:47:48 -0400
Received: by qyk14 with SMTP id 14so4570020qyk.14
	for <grub-devel@gnu.org>; Sat, 16 May 2009 01:47:47 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=8rWzD9Y7SaNH64tpIS+ZK6IXt1USZ5QswhH93Z0UV2c=;
	b=V4FltAx7gc4A8PpOEJ0jMweOMN/3hrzu3945HXzH8K+jhH22o1hYmOfaATmYM7mGgP
	L/Hn6+XIXqFuyo4PTS6qsW2X3IjusVQ8FuER7Tm4XxHNmQN7rDtjCaiy1j0IjeGitc1p
	6/i6Rj+sam28k+E4INusTH00UU2+SRGpehOH0=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=vtAa8a7KSCggwgWUbDbuwfVKAOlfutZay2Q+oAjyFHNjLgTJPMH9CS6py3COXkeweQ
	6sYg8l97rNuQtQlSiPOINj6CRIXoZtijJSjEOWNUDIY2Mdop4g+JvcKv805npj2dG9l5
	Y01KjdBlgeSXeMDI91y8BhPIqlLplEyKi2dMs=
MIME-Version: 1.0
Received: by 10.220.85.67 with SMTP id n3mr5749448vcl.53.1242463667100; Sat, 
	16 May 2009 01:47:47 -0700 (PDT)
In-Reply-To: <7abf96460905150413i6bbca3dfq9f4b728c5c1d41f9@mail.gmail.com>
References: <7abf96460905100214p5fcfee46i26fe7e7dcfc1b306@mail.gmail.com>
	<cone.1242353003.622559.26809.1000@toolshiner.phx1.kidfixit.com>
	<7abf96460905150413i6bbca3dfq9f4b728c5c1d41f9@mail.gmail.com>
Date: Sat, 16 May 2009 18:47:47 +1000
Message-ID: <7abf96460905160147g675d7c4cyb9123f77136554c6@mail.gmail.com>
From: Chip Panarchy <forumanarchy@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [REQUEST]: GRUB2 - As replacement for the Windows BootLoader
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
X-List-Received-Date: Sat, 16 May 2009 08:47:53 -0000

Thanks Joey, finally got around to testing it.

Getting;

Error 1 "Bad filename (must be absolute pathname or blocklist)"

Any other ideas?

Thanks in advance,

Panarchy

On Fri, May 15, 2009 at 9:13 PM, Chip Panarchy <forumanarchy@gmail.com> wro=
te:
> Thanks
>
> Tomorrow, when I boot into Linux, I'll add that line to my menu.lst.
> Then I'll tell you if it works or not.
>
> I was already suggested to request on ReactOS, so I did;
> http://www.reactos.org/forum/viewtopic.php?t=3D6889
>
> Thanks again for replying, if there's any more advice you'd like to
> give, I'd appreciate it.
>
> Thanks in advance,
>
> Panarchy
>
> On Fri, May 15, 2009 at 12:03 PM, Joey Korkames <joey+lists@kidfixit.com>=
 wrote:
>> Chip Panarchy writes:
>>
>>> If not, can we please work on a [PATCH] for GRUB2 to add support for
>>> the Windows kernel?
>>
>> Does this work?
>>
>> =A0insmod ntfs
>> =A0set root=3D(hd0,1)
>> =A0chainloader bootmgr
>>
>> I don't have Vista/2008 so I can't test . . .
>>
>> Perhaps bean's "loadbin" could be extended to support wrapping bootmgr:
>> http://www.mail-archive.com/grub-devel@gnu.org/msg03902.html
>> http://svn.gna.org/viewcvs/grubutil/
>>
>> P.S: You might get more interest from the ReactOS crew (but NT5, not NT6=
, is
>> their target right now)
>> http://svn.reactos.org/svn/reactos/trunk/reactos/boot/freeldr/
>>
>> -joey
>>
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> http://lists.gnu.org/mailman/listinfo/grub-devel
>>
>


