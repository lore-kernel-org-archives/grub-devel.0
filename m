Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KiR25-0005Zq-Or
	for mharc-grub-devel@gnu.org; Wed, 24 Sep 2008 05:51:41 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KiR23-0005ZW-B2
	for grub-devel@gnu.org; Wed, 24 Sep 2008 05:51:39 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KiR21-0005Z1-Tr
	for grub-devel@gnu.org; Wed, 24 Sep 2008 05:51:38 -0400
Received: from [199.232.76.173] (port=46765 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KiR21-0005Ys-5d
	for grub-devel@gnu.org; Wed, 24 Sep 2008 05:51:37 -0400
Received: from aybabtu.com ([69.60.117.155]:37778)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1KiR20-0000aU-Km
	for grub-devel@gnu.org; Wed, 24 Sep 2008 05:51:36 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>) id 1KiQpc-00031a-Qj
	for grub-devel@gnu.org; Wed, 24 Sep 2008 11:38:49 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1KiR0J-0001qs-JC
	for grub-devel@gnu.org; Wed, 24 Sep 2008 11:49:51 +0200
Date: Wed, 24 Sep 2008 11:49:51 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080924094951.GB6973@thorin>
References: <1220530928.4167.49.camel@fz.local> <1220536611.16992.1.camel@dv>
	<48C01D0C.1000300@nic.fi> <1220550619.18782.33.camel@fz.local>
	<20080904194559.GG9133@thorin>
	<1221501383.4278.2.camel@fz.local> <48CEA5EB.4000304@nic.fi>
	<20080917135632.GA23010@thorin> <48D114D0.8040509@nic.fi>
	<1221665040.4339.1.camel@fz.local>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1221665040.4339.1.camel@fz.local>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [RFC] rename update-grub to update-grubcfg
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
X-List-Received-Date: Wed, 24 Sep 2008 09:51:40 -0000

On Wed, Sep 17, 2008 at 05:24:00PM +0200, Felix Zielcke wrote:
> Index: util/update-grub_lib.in
> ===================================================================
> --- util/update-grub_lib.in	(revision 1863)
> +++ util/update-grub_lib.in	(working copy)
> @@ -1,173 +0,0 @@
> -# Helper library for update-grub

If you rename this lib, please keep a stub for backwards compatibility.  This
is part of the API we export to update-grub add-ons, so we should try to
avoid abrupt changes.

I suggest something like:

  echo "warning: this file is deprecated, use grub-mkconfig_lib instead" >&2
  . $path/$to/grub-mkconfig_lib

Also please mind using 'svn copy' or 'svn move' when doing the commit.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


