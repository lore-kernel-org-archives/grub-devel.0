Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NIUTA-00024b-Nd
	for mharc-grub-devel@gnu.org; Wed, 09 Dec 2009 16:53:12 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NIUT7-000237-HG
	for grub-devel@gnu.org; Wed, 09 Dec 2009 16:53:09 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NIUT3-00021F-TO
	for grub-devel@gnu.org; Wed, 09 Dec 2009 16:53:09 -0500
Received: from [199.232.76.173] (port=43662 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NIUT3-00021A-PM
	for grub-devel@gnu.org; Wed, 09 Dec 2009 16:53:05 -0500
Received: from xvm-190-8.ghst.net ([217.70.190.8]:33535 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh-ml@aybabtu.com>) id 1NIUT3-0003Di-0P
	for grub-devel@gnu.org; Wed, 09 Dec 2009 16:53:05 -0500
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh-ml@aybabtu.com>) id 1NIUSz-0003JL-NE
	for grub-devel@gnu.org; Wed, 09 Dec 2009 22:53:03 +0100
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh-ml@aybabtu.com>) id 1NIUSr-0001xu-IH
	for grub-devel@gnu.org; Wed, 09 Dec 2009 22:52:53 +0100
Date: Wed, 9 Dec 2009 22:52:53 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20091209215253.GH7093@thorin>
References: <4B1D3D7E.5000909@gmail.com> <20091207192128.GG6439@riva.ucam.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20091207192128.GG6439@riva.ucam.org>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: autogen.sh warnings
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
X-List-Received-Date: Wed, 09 Dec 2009 21:53:09 -0000

On Mon, Dec 07, 2009 at 07:21:28PM +0000, Colin Watson wrote:
> On Mon, Dec 07, 2009 at 11:38:06AM -0600, Bruce Dubbs wrote:
> > configure.ac:176: required file `./config.rpath' not found
> >
> > The can be fixed by `touch config.rpath`
> 
> configure does actually run this, so I'd recommend copying the file from
> gettext or gnulib instead.

config.{guess,sub} are automatically updated.  Can't config.rpath be
handled the same way?

In any case, this warning is harmless AFAICT.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


