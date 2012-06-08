Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Sd3c7-0006X6-Ou
	for mharc-grub-devel@gnu.org; Fri, 08 Jun 2012 14:08:47 -0400
Received: from eggs.gnu.org ([208.118.235.92]:35205)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <zjohnr@gmail.com>) id 1Sd3c4-0006NS-Rv
	for grub-devel@gnu.org; Fri, 08 Jun 2012 14:08:46 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <zjohnr@gmail.com>) id 1Sd3c2-0006so-Ud
	for grub-devel@gnu.org; Fri, 08 Jun 2012 14:08:44 -0400
Received: from mail-bk0-f41.google.com ([209.85.214.41]:55050)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <zjohnr@gmail.com>) id 1Sd3c2-0006sE-L6
	for grub-devel@gnu.org; Fri, 08 Jun 2012 14:08:42 -0400
Received: by bkcjm19 with SMTP id jm19so2458932bkc.0
	for <grub-devel@gnu.org>; Fri, 08 Jun 2012 11:08:39 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type;
	bh=nypmm+L5urGL/LekxuTKCPOytm2c+VWU5UwehHGFrfU=;
	b=wmymGbg/Ebf7nF6bC4LoM76oHag9i6tThwLKcSYD4NBnhPpDK4hP0OaVHI+fe8pdWt
	UOnQT2Sh6EhnyQuezt4qMvGOLaS2CF8tfyXqNxnqu1r+qdw3jo8akk6Jd7TcJkb53/GJ
	chqQh2Yan4l0gM+PnTwnAlVaFeP6ssmicOmkjGrTq4iDw/uR1IJYrSWODzjqFCqE/5wF
	28UyDCLlmC8b6qgfSIwXE44z+GdziF+KpHzdHFrVfXOED43SS3ip2R1HZR9zcDLMoM1V
	m1B5r3IAyy68F8xUn+G17AxYqkd6VjDsk8PvxDACMSO5N8OJOPpcgRhNdhaFs6WpD4Rr
	fI9A==
MIME-Version: 1.0
Received: by 10.204.13.82 with SMTP id b18mr6681064bka.32.1339178919780; Fri,
	08 Jun 2012 11:08:39 -0700 (PDT)
Sender: zjohnr@gmail.com
Received: by 10.204.54.3 with HTTP; Fri, 8 Jun 2012 11:08:39 -0700 (PDT)
In-Reply-To: <654DF80AD31A344E93DBCC6280BD6DEF4ADA7276@NL0230MBX08N1.DIR.slb.com>
References: <654DF80AD31A344E93DBCC6280BD6DEF4ADA4F37@NL0230MBX08N1.DIR.slb.com>
	<4FCC8675.5050905@gmail.com>
	<654DF80AD31A344E93DBCC6280BD6DEF4ADA70E5@NL0230MBX08N1.DIR.slb.com>
	<4FD21A3E.7040901@gmail.com>
	<654DF80AD31A344E93DBCC6280BD6DEF4ADA7276@NL0230MBX08N1.DIR.slb.com>
Date: Fri, 8 Jun 2012 14:08:39 -0400
X-Google-Sender-Auth: Fsbjz_BOl_zMKx1QCdvSkUJvcWQ
Message-ID: <CAAgMG9zG+WHDHJnyVSh0Ov7E+ZGeP0zCGt1mjRPado2SkS7FEg@mail.gmail.com>
Subject: Re: grub-efi with latest mac mini
From: irrational John <zjboyguard-linux@yahoo.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 209.85.214.41
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 08 Jun 2012 18:08:46 -0000

On Fri, Jun 8, 2012 at 1:35 PM, John Frankish <j-frankish@slb.com> wrote:
>
> If I try "grub-install --target= x86_64-efi /dev/sda", then I believe it will write a new mbr
>

At the risk of diverging from the actual subject of this thread, I
couldn't help asking if you have created a backup of either your
current Mac Mini installation or even just of the (protective or
hybrid?) MBR itself?

You seem to be very worried about what would happen if your MBR was
accidentally over-written. So I would expect that being able to
restore (it) from a backup would be one of the first bullets on your
project checklist. No?

But I guess what especially confuses me is my understanding is that
the MBR is *not* used and is irrelevant when EFI and GPT are used. I
would not expect GRUB to overwrite an MBR in the context of EFI
because it would not accomplish anything. Would it?

-irrational (and confused) john

