Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Q9FeZ-0003Nq-To
	for mharc-grub-devel@gnu.org; Mon, 11 Apr 2011 07:51:35 -0400
Received: from [140.186.70.92] (port=49649 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Q9FeX-0003M1-1q
	for grub-devel@gnu.org; Mon, 11 Apr 2011 07:51:34 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <Bernhard.Treutwein@Verwaltung.Uni-Muenchen.DE>)
	id 1Q9FeV-000174-Eu
	for grub-devel@gnu.org; Mon, 11 Apr 2011 07:51:32 -0400
Received: from mailto2.verwaltung.uni-muenchen.de ([141.84.149.7]:59057)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <Bernhard.Treutwein@Verwaltung.Uni-Muenchen.DE>)
	id 1Q9FeV-00016t-8Y
	for grub-devel@gnu.org; Mon, 11 Apr 2011 07:51:31 -0400
X-IronPort-AV: E=McAfee;i="5400,1158,6312"; a="1938324"
X-IronPort-AV: E=Sophos;i="4.63,338,1299452400"; 
   d="scan'208";a="1938324"
Received: from ex2.zuv.uni-muenchen.de ([172.23.2.108])
	by smtpout2.verwaltung.uni-muenchen.de with ESMTP;
	11 Apr 2011 13:51:29 +0200
Content-class: urn:content-classes:message
MIME-Version: 1.0
Content-Type: text/plain;
	charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-MimeOLE: Produced By Microsoft Exchange V6.5
Date: Mon, 11 Apr 2011 13:51:28 +0200
Message-ID: <239CEBDEE83EB949A48B6DB812AA19F602E379BA@ex2.zuv.uni-muenchen.de>
In-Reply-To: <EX2Kv518QpFEqOrnxfc00001de0@ex2.zuv.uni-muenchen.de>
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
Thread-Topic: Documentation: Installation ?
Thread-Index: Acv3suy+Du/bUA3+TU608kSYnaA8gAAizlMg
From: "Treutwein Bernhard" <Bernhard.Treutwein@Verwaltung.Uni-Muenchen.DE>
To: <grub-devel@gnu.org>
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 141.84.149.7
Subject: Documentation: Installation ?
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
X-List-Received-Date: Mon, 11 Apr 2011 11:51:34 -0000

the current grub manual says (in the last paragraph of Chap 3, just
before Chap. 3.1):

> GRUB comes with boot images, which are normally put in the
> directory '/usr/lib/grub/i386-pc'. Hereafter, the directory where
> GRUB images are initially placed (normally '/usr/lib/grub/i386-pc')
> will be called the image directory, and the directory where the boot
> loader needs to find them (usually '/boot/grub') will be called=20
> the boot directory.

this appears to me that it is left over from Grub Legacy documentation.

Can some of the developers confirm that this is still true for Grub 2
or can/should this paragraph be completely deleted.
--
  Bernhard

