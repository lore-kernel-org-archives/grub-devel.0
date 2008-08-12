Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KSiqg-0002x4-8z
	for mharc-grub-devel@gnu.org; Mon, 11 Aug 2008 21:38:58 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KSiqe-0002uu-M4
	for grub-devel@gnu.org; Mon, 11 Aug 2008 21:38:56 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KSiqd-0002sh-Bk
	for grub-devel@gnu.org; Mon, 11 Aug 2008 21:38:56 -0400
Received: from [199.232.76.173] (port=40375 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KSiqd-0002sZ-3T
	for grub-devel@gnu.org; Mon, 11 Aug 2008 21:38:55 -0400
Received: from ti-out-0910.google.com ([209.85.142.188]:60790)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1KSiqc-0000Xm-LO
	for grub-devel@gnu.org; Mon, 11 Aug 2008 21:38:55 -0400
Received: by ti-out-0910.google.com with SMTP id u5so1083373tia.10
	for <grub-devel@gnu.org>; Mon, 11 Aug 2008 18:38:52 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:mime-version:content-type:content-transfer-encoding
	:content-disposition;
	bh=vHiTRyoaJxZPlaa6+0+JW1CqYEuvGMAPGzAlzLcZ9k0=;
	b=P67WMPIeHYV5QxMnLjUrthtt3NGDZ9RzgYv6ehCdqiJm9M/J5l+td/0w1XYvZg/i0S
	HgOhADBtqJgRLpBSXnKjV5n5F4cFaS8Hub3L7zg8PUKDaTyeFRQ6O6A0y6/dy30PWtkL
	C3O+E156ugEqZdD5AzGeZVAHrEo9gWKShONr0=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:mime-version:content-type
	:content-transfer-encoding:content-disposition;
	b=ZdRWYMXfYa/fJLOuV7b8nEZQE0NUfw5y5hhw5tZqu0ZrBrIPkRl4ygecTkts/5rdp5
	RimtZzGj5orTmyVbq3a1RobXJaA9bczh9BIor8ULeFhTpVuUnea4QmK/qTCw4tcG5fqg
	TETevhueMWThsxFo8vxnrKgDt4C/zYuAzn1cw=
Received: by 10.110.95.15 with SMTP id s15mr10342397tib.45.1218505132784;
	Mon, 11 Aug 2008 18:38:52 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Mon, 11 Aug 2008 18:38:52 -0700 (PDT)
Message-ID: <ca0f59980808111838n49af5008p42dd044d0e8b18c9@mail.gmail.com>
Date: Tue, 12 Aug 2008 09:38:52 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Idea: Use extended blocklist format to support installing to raid
	device.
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
X-List-Received-Date: Tue, 12 Aug 2008 01:38:56 -0000

Hi,

Currently, the blocklist format can only support traditional disk. I'm
thinking about a new format that can be used in raid as well.

The new format is like this:

checksum_0 blocklist_0 checksum_1 blocklist_1 ...

The checksum is the checksum of sectors in the blocklist that follows.
For example:

c1 10+20,40+10 c2 10+50

This means 10-30,40-50 sectors from one disk, then 10-60 sectors from
another disk. The checksum is used to find the correct disk.

For traditional disk, we can also use this format, for example:

c1 10+20,40+10

This can support install to different disk than the one core.img is
in, as it will scan all disks for the correct checksum at runtime.

-- 
Bean


