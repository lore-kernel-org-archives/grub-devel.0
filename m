Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LSA3O-0006uZ-1Y
	for mharc-grub-devel@gnu.org; Wed, 28 Jan 2009 08:02:02 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LSA3L-0006tc-FY
	for grub-devel@gnu.org; Wed, 28 Jan 2009 08:01:59 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LSA3J-0006sK-4N
	for grub-devel@gnu.org; Wed, 28 Jan 2009 08:01:58 -0500
Received: from [199.232.76.173] (port=51225 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LSA3I-0006rs-2p
	for grub-devel@gnu.org; Wed, 28 Jan 2009 08:01:56 -0500
Received: from rv-out-0708.google.com ([209.85.198.242]:59410)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <anthony.cunningham@gmail.com>) id 1LSA3G-0001jO-NX
	for grub-devel@gnu.org; Wed, 28 Jan 2009 08:01:54 -0500
Received: by rv-out-0708.google.com with SMTP id k29so8154691rvb.6
	for <grub-devel@gnu.org>; Wed, 28 Jan 2009 05:01:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:content-type:content-transfer-encoding;
	bh=r9Ux8QLs5U2th5MNH23UkaJ4G+Y3eCqesOz/lHY56NY=;
	b=bH5BMQKcfjHfGJQMjnewpbdkDRG1vWWqe3hhgu49y/KQxmWHK0AqGq6JBI2vXkEXZU
	R4V7M/Dv3w78dMTgV5WMcAlAQoc45RAYMwsW+RtdPrAV2MF0GslJf5tD8c7BG0xT+3Jy
	NXyAK81LLZYiMxndBGJe9a/3xGlll9mq7XggI=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	b=bbPbf2Q9O0LMNu3fuEVIZdipVv3bxFMVqIPjK5LUH6WNyxBlxcU8MzqmRKuNyDh71G
	72H67ZWvsOLzwg1kBaJmYpKB8mS+AtHVARoSNtjw+oxZfsEbuXAyhGNbqkmah2NUUZb7
	aG02HzXD9XVF5HG8kBYpYLX+/A7FC5fXJNvIA=
MIME-Version: 1.0
Received: by 10.141.194.21 with SMTP id w21mr2899307rvp.259.1233147712583; 
	Wed, 28 Jan 2009 05:01:52 -0800 (PST)
Date: Wed, 28 Jan 2009 13:01:52 +0000
Message-ID: <a6a0fea0901280501x45fb8b27td2f583114594ea6@mail.gmail.com>
From: =?ISO-8859-1?Q?Ant=F3in_=D3g_=D3_Cuinneag=E1in?=
	<anthony.cunningham@gmail.com>
To: grub-devel@gnu.org
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Random selections and changing splash screen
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
X-List-Received-Date: Wed, 28 Jan 2009 13:02:00 -0000

Hi my name is Anthony Cunningham and I have recently joined this list.

I'd had some ideas for features for Grub and the wiki mentions putting
them on this list in case they exist, or others may be working on
something similar.

One idea is that after the timeout a random entry is chosen from the
boot menu, instead of default.  The use case I had in mind would be
where multiple distributions are installed and the user would let a
random one boot as an incentive to learn to work with that
distributions package manager, destop environment etc.
the entry could be like :
random  //any random entry
random (4,5,8)  //random of 4, 5 or 8
random not (3,5,9) //random , except these..for not choosing windows
or rescue partitions etc.

Also another feature I thought of (when may exist) is a per entry
splashscreen setting, and moving up and down with the arrow keys would
change the background splashscreen.
I think this would be a nice feature to show OS specific splashscreens
Windows, Red Hat, FreeBSD etc.


Anthony


