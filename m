Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N7EQk-0000Hb-Go
	for mharc-grub-devel@gnu.org; Sun, 08 Nov 2009 15:32:10 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N7EQi-0000FW-ET
	for grub-devel@gnu.org; Sun, 08 Nov 2009 15:32:08 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N7EQe-0000CQ-Me
	for grub-devel@gnu.org; Sun, 08 Nov 2009 15:32:08 -0500
Received: from [199.232.76.173] (port=47725 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N7EQe-0000CJ-Hf
	for grub-devel@gnu.org; Sun, 08 Nov 2009 15:32:04 -0500
Received: from mail-px0-f192.google.com ([209.85.216.192]:39753)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1N7EQe-0002Sx-58
	for grub-devel@gnu.org; Sun, 08 Nov 2009 15:32:04 -0500
Received: by pxi30 with SMTP id 30so1630752pxi.14
	for <grub-devel@gnu.org>; Sun, 08 Nov 2009 12:32:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=w+xOVfiPgNBocG4OWAzB3hlw0JtCtei3TOw0xTAIQTM=;
	b=xeONtgwhULW96VPfc67jjdN3Fyazf72cTeMxqgz6pRU5Ku3+msMa2AJLouSvYfk/s2
	hZhbnFbhUHgBcqq1IEfnlUED+dLIGfn2RN/dMZJqFuKJqKJR8+JNGE5Pc4jfzq2Iep19
	KB/+RDQFdzmpmVIYACMfoWlsZ20rH0nQ/oCDs=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=opyBAhCwGnFw27zKrMYVZzGGYu6QIUyjCTndL4KiICQG37Cj0m2Z4QmdeFQMG59YKR
	ufUaLLX6vpXTWoTn1u0O/chzgLBpSUu+/mEBvDnpBO2snaRknJMJNINlcOPW6by+U6H5
	kRisdgc3d1dHnd/fx9pr8z3G1Va6/B1BflK3M=
MIME-Version: 1.0
Received: by 10.140.161.14 with SMTP id j14mr398514rve.246.1257712322734; Sun, 
	08 Nov 2009 12:32:02 -0800 (PST)
In-Reply-To: <4AF6E563.9070208@gmail.com>
References: <4AF6E563.9070208@gmail.com>
Date: Mon, 9 Nov 2009 04:32:02 +0800
Message-ID: <ca0f59980911081232i73914bax5c275dbf8a543b14@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: bzr is online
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
X-List-Received-Date: Sun, 08 Nov 2009 20:32:09 -0000

On Sun, Nov 8, 2009 at 11:36 PM, Vladimir 'phcoder' Serbinenko
<phcoder@gmail.com> wrote:
> Hello, all. As you may have heard or noticed we had a data corruption in
> bzr repository. We couldn't find for sure what caused it but we could
> recover it, Robert Millan is running regular backups. But please be
> careful in the future.
> 1) Don't use bzr-svn. The IDs won't match anyway so it's useless. I
> removed bzr-svn altogether
> 2) Don't use bzr+ssh. Old daemon on savannah is one of possible vectors.
> --2a format should block it but don't even try please. Use
> sftp://bzr.savannah.gnu.org/srv/bzr/grub/
> <sftp://bzr.savannah.gnu.org/srv/bzr/grub/trunk/grub>
> 3) Take precautions when handling your current branches. As the IDs
> don't match the bzr trunk you need to migrate it anyway. If you have
> small number of branches and history isn't important just create a patch
> and apply it to new bzr branch of current trunk. If you have large
> number of branches or no local copy contact me privately.
> 4) Regularly run "bzr check" on your repository
> 5) Sign your commits. For this add
> create_signatures = always
> to your bazaar.conf
> This has double use: security and integrity.
>
> Currentyl we haven't set up syncronisation between bzr and svn. Wait
> further instructions before comitting to mainstream

Hi,

I just sync my branch with main bzr repo, and find similar issue. It
seems the bzr diff  has bug that could cause problem with renames, for
example, don't use this:

old branch:
bzr diff > aa.diff

new branch:
bzr patch aa.diff

The renamed file could get lost in the process. The only reliable way
to apply patch is to export the whole tree from old branch, and add
them in the new branch.

-- 
Bean

My repository: https://launchpad.net/burg
Document: https://help.ubuntu.com/community/Burg


