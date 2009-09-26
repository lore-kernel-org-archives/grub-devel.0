Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MrSdl-0006zw-Si
	for mharc-grub-devel@gnu.org; Sat, 26 Sep 2009 04:28:25 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MrSdj-0006zR-V6
	for grub-devel@gnu.org; Sat, 26 Sep 2009 04:28:24 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MrSdf-0006xk-0m
	for grub-devel@gnu.org; Sat, 26 Sep 2009 04:28:23 -0400
Received: from [199.232.76.173] (port=34044 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MrSde-0006xY-Ov
	for grub-devel@gnu.org; Sat, 26 Sep 2009 04:28:18 -0400
Received: from mail-fx0-f205.google.com ([209.85.220.205]:34939)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <james.dutton@gmail.com>) id 1MrSdd-0006je-Up
	for grub-devel@gnu.org; Sat, 26 Sep 2009 04:28:18 -0400
Received: by fxm1 with SMTP id 1so2637582fxm.31
	for <grub-devel@gnu.org>; Sat, 26 Sep 2009 01:28:12 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:content-type;
	bh=Zzo94J3dWqbGqU3QLLDSVsxluYYklBmO1n0nUW4PE+8=;
	b=u3Ij9iiDtS1T06+HX/JAEomy7Lj95e9JilMBVjxPzfOT7STQvh2dAg13c8cJHCTfEc
	wWd2YCwXjzz4cJTu3ocouRSkI7FZz3dE8Wl/YVHj9frcQ0F6RpIHoOMkp2z3MHXTpMzi
	9o2fMyUJtqArq2NdL5tqLM1kB87WAljKaakJc=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	b=dIkJEYF+ubRGax5ErCChfu4qNGYg7YbNprqyRqyoAhFkxjFTguuGbP7RQD9eJlsqHG
	b4iHC4fKlKP1qGVw9hZ+5sQ73KVlbejl1Qa5K3k9Soovgwy8YlQIl2Fu9W7Zt6TOLmnT
	iFE6cDGTJVQCcpcyIbtt+4CI6bM7Y4ucffSE4=
MIME-Version: 1.0
Received: by 10.86.158.29 with SMTP id g29mr1697931fge.4.1253953692084; Sat, 
	26 Sep 2009 01:28:12 -0700 (PDT)
Date: Sat, 26 Sep 2009 09:28:12 +0100
Message-ID: <ad2655cb0909260128y1fe1902bm11dcdafebbba8906@mail.gmail.com>
From: James Courtier-Dutton <james.dutton@gmail.com>
To: grub-devel <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Protection of boot sector and embedded area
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
X-List-Received-Date: Sat, 26 Sep 2009 08:28:24 -0000

Hi

Is there a setting for grub-install/grub-setup where, if set, will
never actually over write the boot sector and embedded area of my HD?
I don't mind grub.conf being written to, I just do not want the boot
up executables written to.
For example, if I have an Ubuntu install, and the grub package gets
upgraded, is there a way to stop the automatic update from attacking
the boot and embedded area of my HD?

Kind Regards

James


