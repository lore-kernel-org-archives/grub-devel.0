Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JcJsZ-0004VH-G7
	for mharc-grub-devel@gnu.org; Thu, 20 Mar 2008 08:28:19 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JcJsX-0004Ul-MG
	for grub-devel@gnu.org; Thu, 20 Mar 2008 08:28:17 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JcJsV-0004UV-Sx
	for grub-devel@gnu.org; Thu, 20 Mar 2008 08:28:17 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JcJsV-0004US-O4
	for grub-devel@gnu.org; Thu, 20 Mar 2008 08:28:15 -0400
Received: from ti-out-0910.google.com ([209.85.142.184])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1JcJsV-0004d7-1g
	for grub-devel@gnu.org; Thu, 20 Mar 2008 08:28:15 -0400
Received: by ti-out-0910.google.com with SMTP id a20so362433tia.10
	for <grub-devel@gnu.org>; Thu, 20 Mar 2008 05:28:13 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=Xu4l2OHt24jq9562gXquo2TNULEv/S/rU55myu6PcRQ=;
	b=QMB4i6NfbMNqKhozqYIV2Kg3GcVZtuhGlLBdO/Xp02Ou/LcoHmTB8JKU+ilUWWJH7rRFhZjAGOMWohThn2jaGys3E1j7t6Uztenpr3DmOV+iCRnvvCwFa8hGO6SGj0glCqR0pgvr99c5WTXYCV0YtUaqWzIIv7P+gDGt2s5sO64=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=qz8EajRLhWVR5lTh2w06QoHJE9XkWrNMHZB+qJ/99epyZTzFKDydJCjzevbm7+t7jR2I4cyea1bokjBDCB2HMZxGsqybeGbtU5H8loBf6/h/Z/U4dzUyV8xWHCcwEikWoH1Bcq8gHVtPz0PNTQbEG7ohoQJ5q7zxNiH91TRiPAA=
Received: by 10.110.86.3 with SMTP id j3mr199391tib.9.1206016093088;
	Thu, 20 Mar 2008 05:28:13 -0700 (PDT)
Received: by 10.110.62.19 with HTTP; Thu, 20 Mar 2008 05:28:13 -0700 (PDT)
Message-ID: <ca0f59980803200528p6879cf6an2f06565947e78fb3@mail.gmail.com>
Date: Thu, 20 Mar 2008 20:28:13 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <20080320040905.9tndjqzqf4so880g@webmail.spamcop.net>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <20080320040905.9tndjqzqf4so880g@webmail.spamcop.net>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: Proposal for savedefault implementation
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
X-List-Received-Date: Thu, 20 Mar 2008 12:28:17 -0000

On Thu, Mar 20, 2008 at 4:09 PM, Pavel Roskin <proski@gnu.org> wrote:
> Hello!
>
>  I cannot promise I'll do the coding myself, but I've been thinking of
>  a safe approach to savedefault implementation, and I'd like to share
>  some of my thoughts.
>
>  GRUB should support only one kind of writing to the disk, namely
>  writing to one sector at a specified offset.  Even that is not
>  trivial, as we should try to support BIOS, openfirmware and ATA.  And
>  maybe we should try to support RAID at some point.
>
>  There should be a utility capable of creating a "blessed sector" where
>  GRUB would be allowed to write.  Choosing the location is up to that
>  utility and the user running it.  It could be a bootloader area of a
>  partition, a sector on the first track of the hard drive or a file on
>  the filesystem.
>
>  The utility must ensure that GRUB can write to that sector safely at
>  the boot time.  In particular, it should be indeed aligned at the
>  sector boundary, it should not be compressed or fragmented.  If it's
>  on RAID, the bootloader should know what to do.  Only GRUB and the
>  utility should ever write to that sector.  Using any other tools
>  should be discouraged.
>
>  What could be in the "blessed sector":
>
>  version of the utility that created it
>  minimal version of GRUB allowed to write
>  sector size
>  sector number on the drive
>  data length
>  modification time?
>  counter, which is incremented on write?
>  drives and sectors to write copies to?
>  settings, perhaps stored as 0-terminated strings in the format key=value
>
>  GRUB should read the sector first, perhaps using the filesystem.  It
>  should check that its version is at least the required one.  Then it
>  should re-read the sector by the sector number.  The data should be
>  exactly the same.  That should allow writing by the sector number.
>
>  The command for writing should save variables from the environment.
>  Likewise, reading from the file should copy variables to the
>  environment.

Hi,

I think using a separate sector to store the information is not very
practical. First of all, we need to modify all of the file system
modules  to support this new feature, which require non trivial work
and testing. Besides, some file system doesn't have space for extra
sector, for example, fat12/fat16. It would be annoying if this
function can't be used on such fs.

Perhaps we can just embed the information in core.img itself. We use
blocklist to find out the disk location and write to it. As core.img
is normally too big to fit within a filesystem cluster, we don't have
to worry about inline data. Also, we can read from the sector and
verify its content first, so that we won't overwrite other area even
if blocklist give incorrect result.

About the format, i think storing key=value pairs is all we need.
Other information can be converted to such form. Inside grub2, we can
add a command to mark some variable as persistent, so that its value
will be written to disk automatically (or manually).

-- 
Bean


