Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Hs5Su-0005x7-NR
	for mharc-grub-devel@gnu.org; Sat, 26 May 2007 19:14:28 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Hs5Ss-0005x2-JG
	for grub-devel@gnu.org; Sat, 26 May 2007 19:14:26 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Hs5Sr-0005wm-8z
	for grub-devel@gnu.org; Sat, 26 May 2007 19:14:26 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Hs5Sr-0005wj-1A
	for grub-devel@gnu.org; Sat, 26 May 2007 19:14:25 -0400
Received: from an-out-0708.google.com ([209.85.132.245])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <jerone@gmail.com>) id 1Hs5Sq-0006sm-EB
	for grub-devel@gnu.org; Sat, 26 May 2007 19:14:24 -0400
Received: by an-out-0708.google.com with SMTP id c25so307529ana
	for <grub-devel@gnu.org>; Sat, 26 May 2007 16:14:23 -0700 (PDT)
DKIM-Signature: a=rsa-sha1; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=WgdIGHo7IJYZbKycAJuFTgNdEELsVmia1KgiFIKU1Y6xZE4xOIHVVX2F1TQwAyJaD+gbGLEY+mSBLUgUQLg4Itw/x7GR2UDznkFGlkJxTDGLQc+J623f9NE8LCCkhwvZALmepXBmLhiNzRXobVm5HgUx/YnQZ8bhmDSJzJ1rqKs=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=B3pV/ajcyJr3MQsesEN0EWncHI6P74USngDW6/f3w9KCZsMHdSEZpxaL7CTv3vU1GKCFPQJa9TKzw9Cv9M89nAVAWJdnqbMl4phgH+TIiwxfq/kzRAm7XOAgn9TFMjfG++gKl3HTAVrIEy382XD3yQOjLjY5myuXzp82XJw0PX4=
Received: by 10.100.141.13 with SMTP id o13mr3699600and.1180221263085;
	Sat, 26 May 2007 16:14:23 -0700 (PDT)
Received: by 10.100.137.9 with HTTP; Sat, 26 May 2007 16:14:23 -0700 (PDT)
Message-ID: <9f50a7a00705261614w45d6fa3dt96fb96102d33a1f4@mail.gmail.com>
Date: Sat, 26 May 2007 18:14:23 -0500
From: "Jerone Young" <jerone@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <465322F0.5020109@freemail.gr>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <465322F0.5020109@freemail.gr>
X-detected-kernel: Linux 2.6 (newer, 2)
Subject: Re: installing on x86_64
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
X-List-Received-Date: Sat, 26 May 2007 23:14:27 -0000

Are you sure you did this on an x86-64 install. Current CVS still
suffers from the not being able to properly compile on x86-64 systems.
I am looking into it again now, but I think you may be mistaken in how
you are using it? What distro & gcc version are you using ?

On 5/22/07, Constantine Kousoulos <wuwei@freemail.gr> wrote:
> Hello,
>
> I fetched the latest sources from cvs and tried to install grub2.
> I followed the guide at the wiki http://grub.enbug.org/TestingOnX86.
>
> 'configure --prefix=/boot/grub2': works ok.
> 'make': ok
> 'sudo make install': complaints about missing file
> utils/grub.d/README.  easy to overcome.
> 'sudo grub-install --grub-setup=/boot/grub/grub.cfg /dev/hda':
> there is no arg like '--grub-setup'. i used instead 'grub-install
> --root-directory=/boot/grub2/ /dev/hda'
> 'sudo grub-setup  --directory=/boot/grub
> --device-map=/boot/grub/device.map /dev/hda':
> i get this error
> 'grub-setup: error: cannot stat /boot/grub2/boot.img'
> so i copy boot.img to /boot/grub2. Then i get the same complaint
> about core.img which does not exist.
>
> Any advice is welcome.
>
> Thanks,
> Constantine
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>


