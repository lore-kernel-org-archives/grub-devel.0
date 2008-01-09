Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JCZ0d-0006sa-UF
	for mharc-grub-devel@gnu.org; Wed, 09 Jan 2008 06:22:11 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JCZ0b-0006s9-WF
	for grub-devel@gnu.org; Wed, 09 Jan 2008 06:22:10 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JCZ0X-0006qo-OF
	for grub-devel@gnu.org; Wed, 09 Jan 2008 06:22:09 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JCZ0X-0006ql-HZ
	for grub-devel@gnu.org; Wed, 09 Jan 2008 06:22:05 -0500
Received: from smtp-vbr2.xs4all.nl ([194.109.24.22])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <janneke-list@xs4all.nl>) id 1JCZ0W-0002Pz-6a
	for grub-devel@gnu.org; Wed, 09 Jan 2008 06:22:05 -0500
Received: from peder.flower (peder.xs4all.nl [82.93.198.126])
	by smtp-vbr2.xs4all.nl (8.13.8/8.13.8) with ESMTP id m09BLvU2060477;
	Wed, 9 Jan 2008 12:21:58 +0100 (CET)
	(envelope-from janneke-list@xs4all.nl)
Received: from [127.0.0.1] (localhost [127.0.0.1])
	by peder.flower (Postfix) with ESMTP id 27F2CAC7BA;
	Wed,  9 Jan 2008 12:21:57 +0100 (CET)
From: Jan Nieuwenhuizen <janneke-list@xs4all.nl>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <1199785721.1236.38.camel@peder.flower>
References: <1199785721.1236.38.camel@peder.flower>
Content-Type: text/plain
Organization: lilypond-design.org
Date: Wed, 09 Jan 2008 12:21:56 +0100
Message-Id: <1199877716.12433.6.camel@peder.flower>
Mime-Version: 1.0
X-Mailer: Evolution 2.12.0 
Content-Transfer-Encoding: 7bit
X-Virus-Scanned: by XS4ALL Virus Scanner
X-detected-kernel: by monty-python.gnu.org: FreeBSD 4.6-4.9
Subject: Re: lvm does not work when included in core.img [FIXED]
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
X-List-Received-Date: Wed, 09 Jan 2008 11:22:10 -0000

Jan Nieuwenhuizen writes:

>     grub-mkimage --output=/boot/grub/core.img lvm ext2 pc gpt biosdisk
>     grub-setup --root-device='(lvmraid-lvm0)' '(hd0)'

For the record: lvm should be last, ie

   grub-mkimage --output=/boot/grub/core.img ext2 pc gpt biosdisk lvm

works for me [pc gpt] is optional, but quite handy if you have non-lvm
partitions around.

Jan.

-- 
Jan Nieuwenhuizen <janneke@gnu.org> | GNU LilyPond - The music typesetter
http://www.xs4all.nl/~jantien       | http://www.lilypond.org



