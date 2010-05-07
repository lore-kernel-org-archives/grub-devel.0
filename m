Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OAGim-00054l-FV
	for mharc-grub-devel@gnu.org; Fri, 07 May 2010 02:07:36 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1OAGik-000529-1n
	for grub-devel@gnu.org; Fri, 07 May 2010 02:07:34 -0400
Received: from [140.186.70.92] (port=60858 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OAGih-0004zx-GM
	for grub-devel@gnu.org; Fri, 07 May 2010 02:07:33 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <bvk.groups@gmail.com>) id 1OAGib-0003zN-NM
	for grub-devel@gnu.org; Fri, 07 May 2010 02:07:26 -0400
Received: from mail-vw0-f41.google.com ([209.85.212.41]:43284)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <bvk.groups@gmail.com>) id 1OAGib-0003zC-Kb
	for grub-devel@gnu.org; Fri, 07 May 2010 02:07:25 -0400
Received: by vws10 with SMTP id 10so127807vws.0
	for <grub-devel@gnu.org>; Thu, 06 May 2010 23:07:24 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:received:in-reply-to
	:references:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=cjyCPOlgtYQbgiKwuxh7H8XxaQGHa5T+TZH7xLupoFg=;
	b=Rwg4nKJ1iJSohRA2vUxNsID2zzd/OkPiaTYEHWTcaaKNw73iqFuUTeucd0MnPrPbfv
	R8lVNyJj2MHpuTuNRgvK4tchMX6nT+Ge+tzsQtKH6KndpJcEZ4Sndok+sfhFgNWPTnLA
	x+TJUUN51ObAu/t/5ZIWR7XGwsEzwnAcu9NeM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=AWSWZz1J4j0tclkXLCAAeTnOvGQhTfBkBn27WHfMBmRMcqyxMUZ6qxrSXpIunQpWmm
	1tUlbrfbIhBPu+2x7HvtWSCOVVDMmO9l7aDkDLp1BJ0NtvCDLabSxEaOZnV8rhq+VkXh
	4YyBrrZnxxa39QA9PRYD6cGn3bk1MU2k63Vkk=
MIME-Version: 1.0
Received: by 10.220.63.68 with SMTP id a4mr4608287vci.129.1273212444034; Thu, 
	06 May 2010 23:07:24 -0700 (PDT)
Received: by 10.220.81.132 with HTTP; Thu, 6 May 2010 23:07:23 -0700 (PDT)
In-Reply-To: <alpine.GSO.2.00.1005051100400.101373@oretfbsg.ybpny>
References: <g2pd019d53c1005050341q742954dl191748df5e6203ea@mail.gmail.com>
	<alpine.GSO.2.00.1005051100400.101373@oretfbsg.ybpny>
Date: Fri, 7 May 2010 11:37:23 +0530
Message-ID: <l2jd019d53c1005062307vdbeae917u4acd50d025a14149@mail.gmail.com>
From: BVK Chaitanya <bvk.groups@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] break command support
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 07 May 2010 06:07:34 -0000

On Wed, May 5, 2010 at 11:31 PM, Seth Goldberg <seth.goldberg@oracle.com> w=
rote:
>
> =A0According to the bash manpage if [n] is larger than the # of enclosing
> loops, all loops are exited -- the patch you posted prints an error messa=
ge.
> I'd prefer the bash behvior, if that's OK.
>

My intention is also to be consistent with bash behavior.  I just
missed that case;  it is now fixed in people/bvk/break-cmd branch.


thanks,
--=20
bvk.chaitanya


