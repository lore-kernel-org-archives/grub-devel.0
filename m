Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1Biaip-0004xu-Tx
	for mharc-grub-devel@gnu.org; Thu, 08 Jul 2004 11:22:04 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1Biaio-0004wk-Er
	for grub-devel@gnu.org; Thu, 08 Jul 2004 11:22:02 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1Biaim-0004vD-7g
	for grub-devel@gnu.org; Thu, 08 Jul 2004 11:22:01 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1Biaim-0004v4-0u
	for grub-devel@gnu.org; Thu, 08 Jul 2004 11:22:00 -0400
Received: from [62.108.224.101] (helo=elisya.elisya.spc)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1BiagM-0007jt-2W
	for grub-devel@gnu.org; Thu, 08 Jul 2004 11:19:30 -0400
Received: from localhost (localhost [127.0.0.1])
	by elisya.elisya.spc (Postfix) with ESMTP id CDCD947E
	for <grub-devel@gnu.org>; Thu,  8 Jul 2004 17:17:27 +0200 (CEST)
From: Maurizio Boriani <baux@member.fsf.org>
To: <grub-devel@gnu.org>
Date: Thu, 08 Jul 2004 17:17:27 +0200
Message-ID: <87vfgyjzp4.fsf@yahoo.it>
User-Agent: Gnus/5.1002 (Gnus v5.10.2) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Subject: PPC porting status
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
X-List-Received-Date: Thu, 08 Jul 2004 15:22:02 -0000


Hi all,
   I'd like to contribute to grub2 ppc port, so I had a look (and compiled 
successfully) at sources but haven't figured out which is the actual state 
of this. So my questions are:

1) The builded grubof can really bootstrap at least monolitics kernel 
   (ex. linux) ?
2) What's the state of multiboot support (I know... for ppc there isn't 
   a specified multiboot proto, or at least I don't know it's existence)?
3) What's the global state of ppc port? 
4) What's need to be done?
5) Where do you suggest me to start from?

thanks in advance

-- 
Maurizio Boriani 
GPG key: 0xCC0FBF8F
fingerprint => E429 A37C 5259 763C 9DEE  FC8B 5D61 C796 CC0F BF8F <= fingerprint



