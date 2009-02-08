Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LWDzY-0000UD-6Z
	for mharc-grub-devel@gnu.org; Sun, 08 Feb 2009 13:02:52 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LWDzW-0000TO-3P
	for grub-devel@gnu.org; Sun, 08 Feb 2009 13:02:50 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LWDzU-0000Si-JH
	for grub-devel@gnu.org; Sun, 08 Feb 2009 13:02:49 -0500
Received: from [199.232.76.173] (port=33285 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LWDzU-0000Sc-Bz
	for grub-devel@gnu.org; Sun, 08 Feb 2009 13:02:48 -0500
Received: from aybabtu.com ([69.60.117.155]:35050)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1LWDzT-0000AM-R8
	for grub-devel@gnu.org; Sun, 08 Feb 2009 13:02:48 -0500
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>) id 1LWDuC-0005Qh-IT
	for grub-devel@gnu.org; Sun, 08 Feb 2009 18:57:21 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1LWDyz-0005nC-I7
	for grub-devel@gnu.org; Sun, 08 Feb 2009 19:02:17 +0100
Date: Sun, 8 Feb 2009 19:02:17 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090208180217.GB22127@thorin>
References: <1233866360.3426.31.camel@fz.local> <20090207225222.GU6343@thorin>
	<1234083823.3429.3.camel@fz.local>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1234083823.3429.3.camel@fz.local>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] try to avoid false positives on FAT filesystem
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
X-List-Received-Date: Sun, 08 Feb 2009 18:02:50 -0000

On Sun, Feb 08, 2009 at 10:03:43AM +0100, Felix Zielcke wrote:
> Am Samstag, den 07.02.2009, 23:52 +0100 schrieb Robert Millan:
> 
> > There's one, you forgot to attach it ;-)
> 
> Actually I didn't forgot it, I was too lazy. I thought such a simple
> change doestn't need a patch send to list :)
> Well here it is.

This looks different than what you described:

> Here's a little patch to check if
> bpb.version_specific.fat12_or_fat16.fstype or
> bpb.version_specific.fat32.fstype has the string FAT12/FAT16/FAT32

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


