Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UBhbS-0005jU-Iz
	for mharc-grub-devel@gnu.org; Sat, 02 Mar 2013 03:15:34 -0500
Received: from eggs.gnu.org ([208.118.235.92]:48979)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jordan.uggla@gmail.com>) id 1UBhbP-0005j1-6l
	for grub-devel@gnu.org; Sat, 02 Mar 2013 03:15:32 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <jordan.uggla@gmail.com>) id 1UBhbN-0003Az-AB
	for grub-devel@gnu.org; Sat, 02 Mar 2013 03:15:30 -0500
Received: from mail-pb0-f41.google.com ([209.85.160.41]:33605)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jordan.uggla@gmail.com>) id 1UBhbN-0003As-3s
	for grub-devel@gnu.org; Sat, 02 Mar 2013 03:15:29 -0500
Received: by mail-pb0-f41.google.com with SMTP id um15so2203459pbc.28
	for <grub-devel@gnu.org>; Sat, 02 Mar 2013 00:15:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=x-received:mime-version:in-reply-to:references:from:date:message-id
	:subject:to:content-type;
	bh=vwYeIj0VYBhBQ7dPpwIC+XE2Fx4GP3uAH19GaXVmw/4=;
	b=KY9Y2tEsiFcm8Aj3Gb7pFAXkk3zVJ4/kdduzeIJhtPND75GVFvjF+Wr+lc3/A3/atS
	tNY4ZFX4SKQTXEP2Du6JvAmC8OhrNlKm4aAMeLOR/jMIws25ERMSZohmNpeZmXalTNGb
	HnUZ6g0N5DwIiWEyTnebrdz0FVYpCq9/caMHBSEyLHdIyK+Zj7W3DFLbaCHqW10/GBZ8
	tjLf/wLUb/F7trVslpimGySoqvZEmeSSRtgBVVzQDC0EUYXqzjFcqGp18n4ffdRL9cHG
	yhPVVPGI7m9ecmtj2qnCUobszjdjIhl13slDZwTrQaO5oxqkpYHlaxbJuPjFm+ziuhI/
	7v4Q==
X-Received: by 10.66.164.133 with SMTP id yq5mr22210805pab.160.1362212128497; 
	Sat, 02 Mar 2013 00:15:28 -0800 (PST)
MIME-Version: 1.0
Received: by 10.70.45.2 with HTTP; Sat, 2 Mar 2013 00:14:48 -0800 (PST)
In-Reply-To: <CADO5RbhY=vx_H5WSsb61yCohwDGnDPzoaCE7dYitn4eMWL9L_Q@mail.gmail.com>
References: <BLU002-W38C02C7D622E3B031DD59CFDF80@phx.gbl>
	<CADO5Rbi-zbcqSPzJG=hThG+vZWtp4mA_6QZzZe8DtmJ=_SUeSg@mail.gmail.com>
	<4ECA22CA-4356-4352-81DC-DDD59B8FA635@colorremedies.com>
	<CADO5RbhY=vx_H5WSsb61yCohwDGnDPzoaCE7dYitn4eMWL9L_Q@mail.gmail.com>
From: Jordan Uggla <jordan.uggla@gmail.com>
Date: Sat, 2 Mar 2013 00:14:48 -0800
Message-ID: <CAHh2SOSEXdxi2XEvYce_5iiQ=ggqp5FMKeX_NE70Tq5G3Das2A@mail.gmail.com>
Subject: Re: Console Resolution with GRUB2
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [fuzzy]
X-Received-From: 209.85.160.41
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
X-List-Received-Date: Sat, 02 Mar 2013 08:15:33 -0000

On Fri, Mar 1, 2013 at 10:56 PM, D.J.J. Ring, Jr. <n1ea@arrl.net> wrote:
> Chris,
>
> That doesn't explain why if I go back to grub-legacy everything works.  I

My guess is that you simply didn't have the same mode configured in
grub legacy as you do in grub2. If you don't think that's the case
then please give us some data to work with to determine what the
difference actually is.

Assuming that you're currently using grub2, and that you want a
console and grub menu resolution of 1024x768 please do the following,
in the order given:

1: Ensure that GRUB_GFXMODE in /etc/default/grub is set to "1024x768",
that GRUB_GFXPAYLOAD is either not set, set to "keep" or also set to
"1024x768"

2: Run "grub-mkconfig -o /boot/grub/grub.cfg" to ensure that these
settings have been applied to the grub.cfg in use.

3: Save the full contents of both /etc/default/grub and
/boot/grub/grub.cfg so that you can include them in your reply email.

4: Save the output of "grub-install --version".

5: Reboot and confirm that your console resolution is not 1024x768.

6: Install grub legacy.

7: Configure grub legacy to hand off a mode of 1024x768.

8: Save the full contents of your /boot/grub/menu.lst .

9: Save the output of "grub-install --version" again.

10: Reboot and confirm that your console resolution *is* 1024x768.

Then reply with the two saved outputs of "grub-install --version" and
the full contents of /etc/default/grub, /boot/grub/grub.cfg, and
/boot/grub/menu.lst .

Please do not reply with any other unrelated discussion for now, I
would like to stick to one thing at a time to prevent this thread from
getting more chaotic.

-- 
Jordan Uggla (Jordan_U on irc.freenode.net)

