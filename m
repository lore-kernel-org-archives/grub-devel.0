Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KQSrt-0006fV-5x
	for mharc-grub-devel@gnu.org; Tue, 05 Aug 2008 16:10:53 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KQSrr-0006eq-Gf
	for grub-devel@gnu.org; Tue, 05 Aug 2008 16:10:51 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KQSrp-0006e7-Vc
	for grub-devel@gnu.org; Tue, 05 Aug 2008 16:10:51 -0400
Received: from [199.232.76.173] (port=55937 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KQSrp-0006e2-Qm
	for grub-devel@gnu.org; Tue, 05 Aug 2008 16:10:49 -0400
Received: from aybabtu.com ([69.60.117.155]:39513)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1KQSrp-0006bK-HX
	for grub-devel@gnu.org; Tue, 05 Aug 2008 16:10:49 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>) id 1KQSkV-0002er-Ul
	for grub-devel@gnu.org; Tue, 05 Aug 2008 22:03:16 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1KQSqm-0000Lu-Rh
	for grub-devel@gnu.org; Tue, 05 Aug 2008 22:09:44 +0200
Date: Tue, 5 Aug 2008 22:09:44 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080805200944.GB1113@thorin>
References: <4888E3C5.9090707@t-online.de> <4888E868.10404@t-online.de>
	<20080725204222.GE18149@thorin> <48922F66.4050803@t-online.de>
	<48975C7B.7060803@t-online.de> <20080804200002.GA28904@thorin>
	<48976922.3090109@t-online.de> <20080804214151.GB11798@thorin>
	<489843F7.1070303@t-online.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <489843F7.1070303@t-online.de>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] update-grub for Cygwin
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
X-List-Received-Date: Tue, 05 Aug 2008 20:10:51 -0000

On Tue, Aug 05, 2008 at 02:13:43PM +0200, Christian Franke wrote:
> >
> >Why not have the user write a custom entry then?  I think it clutters the
> >user interface to add options for everything.  If a corner case (boot a non
> >native disk, can't use os-prober) can be supported by creating a new config
> >file, why not do that?  It was the whole reason for designing update-grub 
> >to
> >be easily extensible.
> 
> Even with the new configuration parameter, user can still decide to 
> leave the parameter unset and write a custom entry.

My concern is not with presenting too many options to the user, but with having
to support them.  In general, if a use case can be supported without adding a
new user option, I think it's much better not to add it.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


