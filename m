Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1FHpTs-0003FO-CH
	for mharc-grub-devel@gnu.org; Fri, 10 Mar 2006 16:49:04 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1FHpTp-00036m-8b
	for grub-devel@gnu.org; Fri, 10 Mar 2006 16:49:01 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1FHpTm-0002y9-Qx
	for grub-devel@gnu.org; Fri, 10 Mar 2006 16:49:00 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1FHpTm-0002xR-7Q
	for grub-devel@gnu.org; Fri, 10 Mar 2006 16:48:58 -0500
Received: from [194.109.24.35] (helo=smtp-vbr15.xs4all.nl)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1FHpX8-0005aB-GG
	for grub-devel@gnu.org; Fri, 10 Mar 2006 16:52:26 -0500
Received: from localhost.localdomain (mgerards.xs4all.nl [82.92.27.129])
	by smtp-vbr15.xs4all.nl (8.13.3/8.13.3) with ESMTP id k2ALmtWG080789
	for <grub-devel@gnu.org>; Fri, 10 Mar 2006 22:48:55 +0100 (CET)
	(envelope-from mgerards@xs4all.nl)
Mail-Copies-To: mgerards@xs4all.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <44100C67.6000402@itwm.fraunhofer.de> <878xriwfyv.fsf@xs4all.nl>
	<44118FA5.4040108@itwm.fraunhofer.de>
From: Marco Gerards <mgerards@xs4all.nl>
Date: Fri, 10 Mar 2006 22:48:56 +0100
In-Reply-To: <44118FA5.4040108@itwm.fraunhofer.de> (Martin Vogt's message of
	"Fri, 10 Mar 2006 15:39:33 +0100")
Message-ID: <87zmjyt1h3.fsf@xs4all.nl>
User-Agent: Gnus/5.1007 (Gnus v5.10.7) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by XS4ALL Virus Scanner
Subject: Re: Status of UNDI Support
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
X-List-Received-Date: Fri, 10 Mar 2006 21:49:02 -0000

Martin Vogt <vogt@itwm.fraunhofer.de> writes:

Hi Martin,

> thanks for your reply. I read a bit grub2-devel and found out that there
> are some thoughts about linuxbios support.
> I dont know if linuxbios has some abstraction for network access.
> Usually (clusterenvironment) you get linuxbios with the right
> etherboot  prom installed. The normal way for installing is
> booting an .ebi installer.
> The other way which somtimes is used, you go over pxe to
> the right etherboot image and then load an ebi.
> Only as an idea: It would be great if one grub binary could
> work on then UNDI layer and the etherboot layer (if there is any).

GRUB is quite modular and it should be easy to this.  You can choose
which modules go into the pxe image.  There will be modules for
networking, the drivers and for UNDI.

--
Marco



