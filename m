Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NGfEZ-00046T-0x
	for mharc-grub-devel@gnu.org; Fri, 04 Dec 2009 15:58:35 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NGfEY-00046L-1W
	for grub-devel@gnu.org; Fri, 04 Dec 2009 15:58:34 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NGfET-00044r-Bt
	for grub-devel@gnu.org; Fri, 04 Dec 2009 15:58:33 -0500
Received: from [199.232.76.173] (port=56896 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NGfET-00044j-4L
	for grub-devel@gnu.org; Fri, 04 Dec 2009 15:58:29 -0500
Received: from xvm-190-8.ghst.net ([217.70.190.8]:50723 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh-ml@aybabtu.com>) id 1NGfES-000390-Hq
	for grub-devel@gnu.org; Fri, 04 Dec 2009 15:58:28 -0500
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh-ml@aybabtu.com>) id 1NGfEP-0003hK-O5
	for grub-devel@gnu.org; Fri, 04 Dec 2009 21:58:26 +0100
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh-ml@aybabtu.com>) id 1NGfEP-0000VH-7X
	for grub-devel@gnu.org; Fri, 04 Dec 2009 21:58:25 +0100
Date: Fri, 4 Dec 2009 21:58:25 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20091204205825.GF1528@thorin>
References: <4B17A04D.20505@gmail.com>
	<20091203.110218.244112962.davem@davemloft.net>
	<4B181E03.4080600@gmail.com>
	<20091203.130309.159359980.davem@davemloft.net>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20091203.130309.159359980.davem@davemloft.net>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [PATCH]: Fix sparc64 build...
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
X-List-Received-Date: Fri, 04 Dec 2009 20:58:34 -0000

On Thu, Dec 03, 2009 at 01:03:09PM -0800, David Miller wrote:
> 
> Thanks, but I don't feel comfortable enough with bzr yet.
> 
> I had to struggle just to get things checked out, as the bzr
> package in Debian stable is too old to use to access to repo.
> 
> (For the record I disagree with the source control system choosen,
>  and the fact that a common current Linux distribution doesn't even
>  provide a version of the tool necessary to access the repo really
>  convinces me further of that.)

For a Lenny system the following should do the trick:

  echo "deb http://backports.org/debian lenny-backports main" | sudo tee -a /etc/apt/sources.list
  gpg --keyserver pgp.mit.edu --recv-keys 16BA136C
  gpg --export -a 16BA136C | sudo apt-key add -
  sudo apt-get update
  sudo apt-get install -t lenny-backports bzr

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


