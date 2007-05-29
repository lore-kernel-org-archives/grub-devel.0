Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Ht2IW-0002Cc-Uz
	for mharc-grub-devel@gnu.org; Tue, 29 May 2007 10:03:40 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Ht2IV-0002CN-UI
	for grub-devel@gnu.org; Tue, 29 May 2007 10:03:39 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Ht2IU-0002Ae-BW
	for grub-devel@gnu.org; Tue, 29 May 2007 10:03:39 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Ht2IU-0002AZ-6L
	for grub-devel@gnu.org; Tue, 29 May 2007 10:03:38 -0400
Received: from wa-out-1112.google.com ([209.85.146.182])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <golubovsky@gmail.com>) id 1Ht2IT-0008O1-JX
	for grub-devel@gnu.org; Tue, 29 May 2007 10:03:37 -0400
Received: by wa-out-1112.google.com with SMTP id j4so886497wah
	for <grub-devel@gnu.org>; Tue, 29 May 2007 07:03:36 -0700 (PDT)
DKIM-Signature: a=rsa-sha1; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:mime-version:content-type:content-transfer-encoding:content-disposition;
	b=Vb630Y31ciur1RREfDngwYBUVYLZH8RA7N25xbNvC8B16AdBaSQ/oJNs8zfkUXcT8e/xVjBM8/p5Ilu1H0b7EvTfa8q7gh8Wsc1VxQ8mkjzhcvAyulbw02bsnbJMTCc9/7WCOo3gS7CWiJvJG63AhqoXAdv8UHSlmE5FmKOM/aA=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:to:subject:mime-version:content-type:content-transfer-encoding:content-disposition;
	b=ldgh0UdeHz4XyTmvgXbM/YM9uXIFB1W2wDkGBqOVI7Wol1a8IvSLii+lRoimMg4YGtzJRbH6BKPHWp1ADPrI2F0Fg+T51mHA/zc3GRVT69vjvS25MoW7X7vSZtM3WtGFuq8tUTrc1pB0zTpvXjX4+2OGiDggb+8Hg2PAsWlz/h0=
Received: by 10.114.175.16 with SMTP id x16mr3449623wae.1180447416009;
	Tue, 29 May 2007 07:03:36 -0700 (PDT)
Received: by 10.114.192.18 with HTTP; Tue, 29 May 2007 07:03:35 -0700 (PDT)
Message-ID: <bcba51a0705290703l2406822ag4b446da48e943968@mail.gmail.com>
Date: Tue, 29 May 2007 10:03:35 -0400
From: "Dimitry Golubovsky" <golubovsky@gmail.com>
To: grub-devel@gnu.org
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
X-detected-kernel: Linux 2.6 (newer, 2)
Subject: Is it possible to issue a VBE3.0 call from Grub (1.95) to set
	desired refresh rate?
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
X-List-Received-Date: Tue, 29 May 2007 14:03:40 -0000

Hi,

I am using Linux 2.6 on x86-64 with framebuffer console, VIA Unichrome
integrated graphics chip on a VIA K9MM-V motherboard.

When the videomode is set using Linux kernel boot options
(video=vesafb vga=...), default refresh rate is 60Hz which causes
visible blinking on a CRT monitor. The vesafb-tng driver does not work
in 64 bit kernels. Kernel framebuffer driver modules specific to VIA
Unichrome were tried, but none worked.

Is setting a videomode via VBE3.0 call 4f02h with desired refresh rate
possible from within Grub - using the grub.cfg file, or with some
programming?

Another thing, how to pass parameters to Linux kernel so that it does
not attempt to change the video mode when loading the vesafb
framebuffer driver?

Video mode needs to be set just once, during the boot process.

Thanks.

PS I am completely new to Grub, but familiar with low-level programming.

-- 
Dimitry Golubovsky

Anywhere on the Web


