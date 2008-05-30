Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K27I8-00060m-10
	for mharc-grub-devel@gnu.org; Fri, 30 May 2008 12:17:20 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K27I6-00060O-Pk
	for grub-devel@gnu.org; Fri, 30 May 2008 12:17:18 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K27I5-0005zk-Aw
	for grub-devel@gnu.org; Fri, 30 May 2008 12:17:18 -0400
Received: from [199.232.76.173] (port=34709 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K27I5-0005zh-6O
	for grub-devel@gnu.org; Fri, 30 May 2008 12:17:17 -0400
Received: from ti-out-0910.google.com ([209.85.142.186]:39455)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1K27I4-0003xI-Ca
	for grub-devel@gnu.org; Fri, 30 May 2008 12:17:17 -0400
Received: by ti-out-0910.google.com with SMTP id u5so3794099tia.10
	for <grub-devel@gnu.org>; Fri, 30 May 2008 09:17:13 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=XcF/IcAesKoCDqEAE4asck/TNZTW753mf+8I5Uv+LoQ=;
	b=bIwk4gEoHl7tF+CfAye9wE+3/FUEuMhdHyZkXcrBFdeUkoAvJOwnF7lin3nw+s/JGIWUzyOXcIoCSGhqVIfgpK+G+gw0sqWp2RV+sNdwLSS2Bo7kh+a2BhZkVPvFWNG2yInRyoNN2fyx+XefU0mnpIZza6q1hwoYw/JbMk6WriU=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=AoHt6y3CvLS9VG6Fihyx43ZkyfMIq7U93fRgBlyjBRMmtCX2bL7U3wjwwAYswTmMTDEMpeMAvj0Qxy5abVqtmxiDb9C5imDcLBBGdpHTlHxm3Gzhn0i3Gj64GNGPsLk48vUerJ3O6skbzTNgUCrTTkIsbzSP27PVR96Gn+Jop4k=
Received: by 10.110.15.19 with SMTP id 19mr747903tio.42.1212164232009;
	Fri, 30 May 2008 09:17:12 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Fri, 30 May 2008 09:17:11 -0700 (PDT)
Message-ID: <ca0f59980805300917n69ec5010s5c89dd30bf15b9e9@mail.gmail.com>
Date: Sat, 31 May 2008 00:17:11 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <48402600.8090805@isaac.cedarswampstudios.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <4840123A.5020003@isaac.cedarswampstudios.org>
	<20080530151837.GA7529@thorin>
	<48402600.8090805@isaac.cedarswampstudios.org>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: macbook EFI experiences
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
X-List-Received-Date: Fri, 30 May 2008 16:17:19 -0000

On Sat, May 31, 2008 at 12:06 AM, Isaac Dupree
<id@isaac.cedarswampstudios.org> wrote:
> Robert Millan wrote:
>>
>> On Fri, May 30, 2008 at 10:42:02AM -0400, Isaac Dupree wrote:
>>>
>>> okay, I just tried a few days ago's grub2 CVS without patches for i386
>>> efi, because presumably if that doesn't work for me then nothing else will
>>> either (though it's possible that a working x86-64 would work better for
>>> this particular EFI firmware, I suppose)
>>
>> Actually, I think it's better supported via grub-pc.  In BIOS we have a
>> workaround for the keyboard bug.  Was there any other kind of trouble?
>
> No it's not.  I can't use the keyboard on BIOS here, except sometimes for
> one single keystroke or more if I get lucky (true for linux CD booting, not
> just grub2); but the keyboard works fine on EFI and always has.  (Or was
> that workaround you mentioned in grub2 introduced sometime in the last year,
> in which case I should upgrade my grub2-bios installation?)

This problem should be gone by now, try the cvs version ?

BTW, I think you should use bios if you can. I remember seeing some
post about the video driver needs video bios for initialization. In
pure EFI mode, it will fallback to frame buffer mode which is slower.
I don't know if this have been fixed by now.

-- 
Bean


