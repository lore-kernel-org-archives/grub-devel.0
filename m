Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JZBpP-0001Rk-5F
	for mharc-grub-devel@gnu.org; Tue, 11 Mar 2008 17:16:07 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JZBpO-0001Q4-9E
	for grub-devel@gnu.org; Tue, 11 Mar 2008 17:16:06 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JZBpM-0001NC-TW
	for grub-devel@gnu.org; Tue, 11 Mar 2008 17:16:06 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JZBpM-0001N2-O9
	for grub-devel@gnu.org; Tue, 11 Mar 2008 17:16:04 -0400
Received: from wf-out-1314.google.com ([209.85.200.169])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <jellegeerts@gmail.com>) id 1JZBpM-0006eX-JE
	for grub-devel@gnu.org; Tue, 11 Mar 2008 17:16:04 -0400
Received: by wf-out-1314.google.com with SMTP id 29so2554338wff.24
	for <grub-devel@gnu.org>; Tue, 11 Mar 2008 14:16:03 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=plfGCrP2K/aK/AZbfLNuu8vmQubCEb5j0xe+rpYeWfY=;
	b=Q4Q+P1NQShsI6eDvAk63Ma9u//M92zRgeghKZ6p6tGCZwqj9aZJ33oNaO7fk8noVoUv4p2kzRds42fk+TS4nUNgshpAkk4KUc712udBCru2vuHPhn4djWKxysH+QLqmKnFSiuOia6jtOUaE6nKZPoXInxuITSvbdue+48bvZVXQ=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=E/ODVy83JZLRBdJ/WXCIi88yMIgeahxWDfN19nLuSlmxzqRV6VmWwZ2REtjyiC1yJMJvKrG7iY9OgJNKuXPYhITLRbONBGri+LluFxtOl+DIFmjDayceRp3WPs9qfBnEVsIvC2MqnsS17CjGf+FAkDrtlWJAkYCyUiwWQeat1aw=
Received: by 10.142.251.9 with SMTP id y9mr3175243wfh.43.1205270163644;
	Tue, 11 Mar 2008 14:16:03 -0700 (PDT)
Received: by 10.142.174.17 with HTTP; Tue, 11 Mar 2008 14:16:03 -0700 (PDT)
Message-ID: <bf2cff050803111416i76a6e53bu9039385d61b5b1a4@mail.gmail.com>
Date: Tue, 11 Mar 2008 22:16:03 +0100
From: "Jelle Geerts" <jellegeerts@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <1205251035.7067.12.camel@dv>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <bf2cff050803092049l1c34c2c3s3a7b9d4d220b91a2@mail.gmail.com>
	<20080310142019.GB2829@thorin>
	<bf2cff050803110300n21dd0152m4358d4fbc7d2034@mail.gmail.com>
	<1205251035.7067.12.camel@dv>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: GRUB-1.96 won't boot, boots into rescue prompt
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
X-List-Received-Date: Tue, 11 Mar 2008 21:16:06 -0000

Nice, I'll remember this for future debugging :)
As I installed Arch now, everything works as normal again.

Thank you.

On Tue, Mar 11, 2008 at 4:57 PM, Pavel Roskin <proski@gnu.org> wrote:
> On Tue, 2008-03-11 at 11:00 +0100, Jelle Geerts wrote:
>
>  > Phew, I uninstalled Gentoo and reinstalled Arch so I can't remember
>  > for sure what modules were listed :(
>  > I can remember 'ext2' was loaded.
>
>  Interesting.  If some modules were loaded, then disk access was working
>  initially.  But it stopped working at some point.  Maybe it was the
>  "ata" module?  It should not be loaded by default, but maybe it was
>  loaded for some reason.
>
>
>  > Also, 'insmod normal' resulted in the same "error: unknown device" error.
>
>  That's not surprising considering that no devices can be accessed.
>
>  I normally verify the GRUB installation by running this as root:
>
>  qemu -hda /dev/sda
>
>  where /dev/sda is the bootable hard drive.  It should be safe if you
>  don't try to boot anything.  It's even possible to install GRUB 2, test
>  it with qemu and then install GRUB 1 without having to reboot.
>
>  Checking with qemu can separate BIOS issues from issues with GRUB 2
>  itself (wrong module dependencies) and grub.cfg (loading "ata" module).
>
>  --
>  Regards,
>  Pavel Roskin
>
>
>
>
>  _______________________________________________
>  Grub-devel mailing list
>  Grub-devel@gnu.org
>  http://lists.gnu.org/mailman/listinfo/grub-devel
>


