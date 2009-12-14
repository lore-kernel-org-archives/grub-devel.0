Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NK19J-0008HY-JW
	for mharc-grub-devel@gnu.org; Sun, 13 Dec 2009 21:59:01 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NK19I-0008Gp-1H
	for grub-devel@gnu.org; Sun, 13 Dec 2009 21:59:00 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NK19D-0008Ct-Iz
	for grub-devel@gnu.org; Sun, 13 Dec 2009 21:58:59 -0500
Received: from [199.232.76.173] (port=49207 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NK19D-0008Cq-Cz
	for grub-devel@gnu.org; Sun, 13 Dec 2009 21:58:55 -0500
Received: from norbert.marlboro.edu ([206.192.68.80]:48212)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <ml@isaac.cedarswampstudios.org>) id 1NK19D-0002e8-02
	for grub-devel@gnu.org; Sun, 13 Dec 2009 21:58:55 -0500
Received: from akbar.marlboro.edu (akbar.marlboro.edu [10.1.2.5])
	by norbert.marlboro.edu (Postfix) with ESMTP id 256B1D1507;
	Sun, 13 Dec 2009 21:58:25 -0500 (EST)
Received: from xyz.marlboro.edu (xyz.marlboro.edu [10.1.2.29])
	by akbar.marlboro.edu (Postfix) with ESMTP id 14EA011E6F2;
	Sun, 13 Dec 2009 21:58:25 -0500 (EST)
Received: from [10.1.4.38] (mdhcp38.marlboro.edu [10.1.4.38])
	by xyz.marlboro.edu (Postfix) with ESMTP id 773133AC029;
	Sun, 13 Dec 2009 21:58:15 -0500 (EST)
Message-ID: <4B25A9CD.5030002@isaac.cedarswampstudios.org>
Date: Sun, 13 Dec 2009 21:58:21 -0500
From: Isaac Dupree <ml@isaac.cedarswampstudios.org>
User-Agent: Thunderbird 2.0.0.23 (X11/20090817)
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <1260523561-19086-1-git-send-email-yi.zhu@intel.com>	<1260524367.2832.10.camel@fz.local>
	<1260758922.12157.281.camel@debian>
In-Reply-To: <1260758922.12157.281.camel@debian>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Marlboro-MailScanner-Information: Please contact techsupport@marlboro.edu
	for more information
X-Marlboro-MailScanner: Found to be clean, clean
X-Marlboro-Information: Please contact techsupport@marlboro.edu for more
	information
X-Marlboro-MailScanner-ID: 256B1D1507.A73EF
X-Marlboro-SpamCheck: not spam, SpamAssassin (not cached, score=-1.799,
	required 6, autolearn=disabled, ALL_TRUSTED -1.80, BAYES_50 0.00)
X-Marlboro-MailScanner-From: ml@isaac.cedarswampstudios.org
X-Marlboro-MailScanner-Watermark: 1261364305.47214@e1G+SUBDo4gS8e5Dh9UPHg
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [PATCH] Backup old boot sectors before installation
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
X-List-Received-Date: Mon, 14 Dec 2009 02:59:00 -0000

Zhu Yi wrote:
> 3. The backup policy.
> 
> Garimella's patch backups every time before grub-setup overwrote the
> boot sectors. There might be a problem when someone run
> grub-setup/grub-install twice. So the backup image ends up with the
> grub2 boot sectors. This makes the recovery for the "real" boot sectors
> impossible. My patch won't overwrite if a previous backup image already
> existed. grub-install will remove the backup image after a successful
> recovery.

maybe the boot sector is small enough that we could just keep separate 
additional backup files each time grub-setup/grub-install is used? e.g.
backup-1
backup-2
backup-3

or maybe using date/time instead of sequential numbering would be nicer.

-Isaac


