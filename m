Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NOQHk-0002jT-DT
	for mharc-grub-devel@gnu.org; Sat, 26 Dec 2009 01:37:56 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NOQHh-0002hi-Ip
	for grub-devel@gnu.org; Sat, 26 Dec 2009 01:37:53 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NOQHf-0002fv-FQ
	for grub-devel@gnu.org; Sat, 26 Dec 2009 01:37:52 -0500
Received: from [199.232.76.173] (port=33249 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NOQHf-0002fl-7u
	for grub-devel@gnu.org; Sat, 26 Dec 2009 01:37:51 -0500
Received: from fg-out-1718.google.com ([72.14.220.159]:12647)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <richardvoigt@gmail.com>) id 1NOQHe-0002k8-TA
	for grub-devel@gnu.org; Sat, 26 Dec 2009 01:37:51 -0500
Received: by fg-out-1718.google.com with SMTP id 19so4488788fgg.12
	for <grub-devel@gnu.org>; Fri, 25 Dec 2009 22:37:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=64dIptypTQbAGYcT+F+eAPcBf+lzWf2SzVpsKPdWQvE=;
	b=n3AH/Rn5NhrGOdgFwInwID73fMpSwPD0/WIDPiXHOOPu+XtlT/IJXpysaz0kTPmwB5
	on5bmemkBboZHvRJRSvoWPW08NbckEuSm40FG5ciBrcfWjUsPfLSLaCE9Lx5LTF/g4DP
	hvZekim7/fwxolR8yi1LHO7Y4FgsA3dJbNFZI=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=EPNlBzPtokDDk+Yd0+OTWhzTArrh2n966DHDb1FJMJp1xGin3HUfsExTL80KYgHgs9
	JJrxtMuZ1tRjXp+GTkKs/t2F3mMz/9r4gyBNQnKM4fBNaxx4uyk0LxycfYa2ZJwNhVND
	ejC+PMne/slq5WBPHU+1g/RVNVlw+4NoL0hZk=
MIME-Version: 1.0
Received: by 10.239.183.211 with SMTP id v19mr1477929hbg.107.1261809469469; 
	Fri, 25 Dec 2009 22:37:49 -0800 (PST)
In-Reply-To: <1261776099.7932.4.camel@fz.local>
References: <12617757591183012492@webmail.mandic.com.br>
	<1261776099.7932.4.camel@fz.local>
Date: Sat, 26 Dec 2009 00:37:49 -0600
Message-ID: <2e59e6970912252237h5a587ac9o7c6d0d48aad0811f@mail.gmail.com>
From: "richardvoigt@gmail.com" <richardvoigt@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Grub is the bootloader used on Win7?
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sat, 26 Dec 2009 06:37:54 -0000

On Fri, Dec 25, 2009 at 3:21 PM, Felix Zielcke <fzielcke@z-51.de> wrote:
> Am Freitag, den 25.12.2009, 19:15 -0200 schrieb Renato S.Yamane:
>> Hi,
>>
>> I=C2=B4m a GNU/Linux user, but I have a computer with Windows too (fresh
>> install, with NO Linux installed)
>>
>> Recently, my RAID5 failed, sometimes I get a corrupetd system and I
>> see Windows loading GRUB!
>>
>> Anyone now if Windows7 is using Grub as default bootloader (because I
>> don=C2=B4t believe that Grub is installed on my BIOS)?
>>
>> - This is the first message error:
>> http://img31.imageshack.us/img31/7215/img0227s.jpg
>>
>> - When I press "Enter" I see this:
>> http://img10.imageshack.us/img10/5285/img0225jm.jpg
>>
>> - And this is the commands available:
>> http://img85.imageshack.us/img85/7056/img0229w.jpg
>>
>> Best regards and Merry Christimas!
>> Renato S. Yamane
>
> Official Windows 7 from Microsoft unmodified, i.e. not some preinstalled
> OEM Version does clearly not use GRUB4DOS nor plain GRUB Legacy nor GRUB
> 2.
> They still use bootmgr which they introduced with Vista, which is
> basically though the old ntldr from NT4/2000/XP just a bit modified.

SLIC is part of the mechanism Windows (many versions) uses to volume
license to OEMs and enable OEM recovery disks which only work on a
particular brand or model of computer.  The SLIC is supposed to be
included in the system BIOS by the OEM... but software pirates
sometimes patch the SLIC into the BIOS or use a hotpatch program to
load it before booting into Windows (Windows can't tell whether the
SLIC came legit from an OEM BIOS or from a user hack).  It looks like
this system is running an illegal copy of Windows, or at the very
least improperly activated.  Since Windows 7 was released only in
October, there should still be time to get a refund from the company
who sold you the fake copy of Windows, the Microsoft Anti-piracy
hotline would probably be helpful in forcing the company to provide
you with a legitimate copy.

http://www.microsoft.com/piracy/reporting.mspx


