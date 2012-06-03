Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SbCS8-0000Lv-Ei
	for mharc-grub-devel@gnu.org; Sun, 03 Jun 2012 11:10:48 -0400
Received: from eggs.gnu.org ([208.118.235.92]:44696)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <peter.senna@gmail.com>) id 1SbCS6-0000Kt-04
	for grub-devel@gnu.org; Sun, 03 Jun 2012 11:10:47 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <peter.senna@gmail.com>) id 1SbCS4-0004Gi-88
	for grub-devel@gnu.org; Sun, 03 Jun 2012 11:10:45 -0400
Received: from mail-wg0-f49.google.com ([74.125.82.49]:41678)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <peter.senna@gmail.com>) id 1SbCS3-0004GX-VY
	for grub-devel@gnu.org; Sun, 03 Jun 2012 11:10:44 -0400
Received: by wgbds1 with SMTP id ds1so2485381wgb.30
	for <grub-devel@gnu.org>; Sun, 03 Jun 2012 08:10:41 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:date:message-id:subject:from:to:content-type;
	bh=wrOEzW1b1ZXyZEmuQLQXJEPQnfehxc5qg6vbJzc+MoY=;
	b=V3I6hH44ToGR8vqJlsWZnMvmaGMpLEW8hbiqJVUbkcsyhg8Uy4FmGf93Y+CFizDBr8
	mrHrw6lHmwfNDll6iNvvca5JDrDO4gnmHJIMGtqCUr7xIKABcm6rUtoB+nuMOj+8dEIy
	LgT8/2KhRIwlx+d+LfPZgVptIO+V9ANd57tKu1uskr9/O2TFF8XVlm8ZcfgwDSagFN4j
	7Dd8R+eoB0mlg8+g5oOSGMjUR3fEZXjgPmyKObSSTETWvu6lOqptgquZ1Z4p8Cp/LtBr
	ticjWKlzRPJy/B5+Mds0MgPM1upfeRx/L2/utMEJ67R1+aWNYfK5ynfioZVtxMNJ+CDK
	4gjg==
MIME-Version: 1.0
Received: by 10.216.198.23 with SMTP id u23mr8315533wen.195.1338736241415;
	Sun, 03 Jun 2012 08:10:41 -0700 (PDT)
Received: by 10.223.94.148 with HTTP; Sun, 3 Jun 2012 08:10:41 -0700 (PDT)
Date: Sun, 3 Jun 2012 12:10:41 -0300
Message-ID: <CA+MoWDoHPbLixxc0O2S60BADTQvR+wOm_tejw6f+ovRZUyhFMA@mail.gmail.com>
Subject: initrd less config file at /etc/grub.d
From: Peter Senna Tschudin <peter.senna@gmail.com>
To: grub-devel@gnu.org
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 74.125.82.49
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
X-List-Received-Date: Sun, 03 Jun 2012 15:10:47 -0000

Dear list,

Do you have interest in adding a file at /etc/grub.d that would create
entries at grub2.cfg for booting without initrd?

I have a working version of a file that does it. I would work on the
file to make it simpler/better if you have interest in adding it to
the project. Please see the file at:

https://github.com/petersenna/Fedora17-fastboot/blob/master/etc/grub.d/05_custom_noinitrd

[]'s

Peter

-- 
Peter Senna Tschudin
peter.senna@gmail.com
gpg id: 48274C36

