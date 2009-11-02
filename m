Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N50iL-0007qk-Ep
	for mharc-grub-devel@gnu.org; Mon, 02 Nov 2009 12:29:09 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N50iJ-0007og-Hi
	for grub-devel@gnu.org; Mon, 02 Nov 2009 12:29:07 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N50iE-0007jM-7d
	for grub-devel@gnu.org; Mon, 02 Nov 2009 12:29:07 -0500
Received: from [199.232.76.173] (port=37990 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N50iD-0007j9-O1
	for grub-devel@gnu.org; Mon, 02 Nov 2009 12:29:02 -0500
Received: from mail2-relais-roc.national.inria.fr ([192.134.164.83]:24825)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <samuel.thibault@labri.fr>)
	id 1N50iC-0006JH-Pj
	for grub-devel@gnu.org; Mon, 02 Nov 2009 12:29:01 -0500
X-IronPort-AV: E=Sophos;i="4.44,668,1249250400"; d="scan'208";a="36034018"
Received: from unknown (HELO const.ipv6) ([193.50.110.76])
	by mail2-relais-roc.national.inria.fr with ESMTP/TLS/AES256-SHA;
	02 Nov 2009 18:28:58 +0100
Received: from samy by const.ipv6 with local (Exim 4.69)
	(envelope-from <samuel.thibault@labri.fr>) id 1N50iA-0003u1-5D
	for grub-devel@gnu.org; Mon, 02 Nov 2009 18:28:58 +0100
Date: Mon, 2 Nov 2009 18:28:58 +0100
From: Samuel Thibault <samuel.thibault@ens-lyon.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20091102172858.GY5001@const.bordeaux.inria.fr>
References: <20091102023334.GD4557@const.famille.thibault.fr>
	<20091102135202.GD7765@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20091102135202.GD7765@thorin>
User-Agent: Mutt/1.5.12-2006-07-14
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH,HURD] Fix GNU/Hurd partition number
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
X-List-Received-Date: Mon, 02 Nov 2009 17:29:07 -0000

Robert Millan, le Mon 02 Nov 2009 14:52:02 +0100, a écrit :
> On Mon, Nov 02, 2009 at 03:33:34AM +0100, Samuel Thibault wrote:
> > 	* util/hostdisk.c (grub_util_biosdisk_get_grub_dev): Subtract 1 from
> > 	GNU partition number to get internal grub DOS partition number.
> 
> Are you sure this is needed?  We use the same numbering scheme as GNU/Hurd.
> (hd0,1) means first partition, so does /dev/hd0s1.

Externally, yes.
Internally, no, cf make_device_name:

if (dos_part >= 0)
    sprintf (p + strlen (p), ",%d", dos_part + 1);

so from hd0s1 I need to provide dos_part==0 in order to get (hd0,1).

Samuel


