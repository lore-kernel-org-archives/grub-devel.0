Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1M2X53-0002F2-EQ
	for mharc-grub-devel@gnu.org; Fri, 08 May 2009 16:54:05 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1M2X52-0002Ep-On
	for grub-devel@gnu.org; Fri, 08 May 2009 16:54:04 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1M2X4y-0002DY-Tz
	for grub-devel@gnu.org; Fri, 08 May 2009 16:54:04 -0400
Received: from [199.232.76.173] (port=44547 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1M2X4y-0002DV-LB
	for grub-devel@gnu.org; Fri, 08 May 2009 16:54:00 -0400
Received: from mail-ew0-f162.google.com ([209.85.219.162]:44063)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <umphress@gmail.com>) id 1M2X4y-0003AA-91
	for grub-devel@gnu.org; Fri, 08 May 2009 16:54:00 -0400
Received: by ewy6 with SMTP id 6so2236734ewy.42
	for <grub-devel@gnu.org>; Fri, 08 May 2009 13:53:59 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:cc:content-type
	:content-transfer-encoding;
	bh=6v9Gz/gwJbdDQSJ7fTMHd6XlMWYjxWJTt2XcrKFjNUo=;
	b=mij1/BOexTU5XQuDi2kFE3rFNgAQpAR1JzatAwds0nBh+zvHYG4I6zdoIxxdIvwwJW
	Yry0f6K7CcmHtpGBpwKT6CI3apxEArkKOHfVHLx9Zgpnol3IMNmEYWj6CLxiK4E00IqR
	p3q7mmbimLgBmmmtFsEzxsVDb1dz5zXcxX12M=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type:content-transfer-encoding;
	b=JQg7KVhTjGkzYcnZs7xZtDTLfKYMCgF2GhX4mqDsmqvAXSioNTPKk/Mp5/Gb+JZdkX
	kaPGdmlVPkfSfAwtlTXAqi/R55IUThPfETjOPdZmrki+c0r9us8GBs+2R823gfQc2n4/
	6YxIbMk0DPj8ok4Fe+EMA3ju97Kkxlim7tHmI=
MIME-Version: 1.0
Received: by 10.210.142.6 with SMTP id p6mr1290357ebd.59.1241816039515; Fri, 
	08 May 2009 13:53:59 -0700 (PDT)
In-Reply-To: <200905081344.39769.colin@gibibit.com>
References: <1f29b8940905080048i24f0b441w151f915ce81ed8aa@mail.gmail.com>
	<200905080930.55237.ml@isaac.cedarswampstudios.org>
	<1f29b8940905081052o2dfe4973hf2eb671d4e72c95e@mail.gmail.com>
	<200905081344.39769.colin@gibibit.com>
Date: Fri, 8 May 2009 15:53:59 -0500
Message-ID: <1f29b8940905081353j4bc43c96p8b667618ff1c5d2d@mail.gmail.com>
From: Chris Umphress <umphress@gmail.com>
To: Colin D Bennett <colin@gibibit.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Cc: grub-devel@gnu.org
Subject: Re: Grub Scripting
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
X-List-Received-Date: Fri, 08 May 2009 20:54:04 -0000

On Fri, May 8, 2009 at 3:44 PM, Colin D Bennett <colin@gibibit.com> wrote:
> Chris Umphress wrote on Friday 08 May 2009:
>> We'll overwrite the boot loader and restore the partition table if it
>> was destroyed. That would be handled from a custom, bootable live-CD
>> or thumbdrive. This is going to be used on laptops that are lent out
>> and it is one more way that we can try to force people to return them
>> without sending the police out. This is why we need it automated.
>
> It seems like just disabling the GRUB boot menu entries would be a better
> method than actually wiping the MBR/partition table/etc. =A0A somewhat ro=
bust
> way (so that it's not trivial for a user to set back the BIOS date after =
the
> system has locked them out) would be to set a flag in the GRUB boot parti=
tion
> that indicates the system is to be locked down. =A0Then whenever that fla=
g is
> set, instead of using the normal boot setup, your GRUB script displays a
> message to the user like "Your usage period of this computer has expired.
> Please return it to [your org. here]."

That would be a simpler solution. By destroying the partition table we
are ensuring that a Windows XP CD with the "fixmbr" command won't
return the system to working order. A lot of kids are clever enough to
pull that off.

It is a slippery slope for how much is too much work for the actual results=
.

--=20
Chris Umphress <http://www.epicvoyage.org>


