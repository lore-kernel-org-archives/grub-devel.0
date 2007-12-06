Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1J0GTj-00062e-Ow
	for mharc-grub-devel@gnu.org; Thu, 06 Dec 2007 08:09:23 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1J0GTh-0005ya-Ei
	for grub-devel@gnu.org; Thu, 06 Dec 2007 08:09:21 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1J0GTe-0005qx-J6
	for grub-devel@gnu.org; Thu, 06 Dec 2007 08:09:20 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1J0GTe-0005qh-Fz
	for grub-devel@gnu.org; Thu, 06 Dec 2007 08:09:18 -0500
Received: from mailout08.sul.t-online.de ([194.25.134.20]
	helo=mailout08.sul.t-online.com)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <Christian.Franke@t-online.de>) id 1J0GTa-0007ol-QG
	for grub-devel@gnu.org; Thu, 06 Dec 2007 08:09:15 -0500
Received: from fwd30.aul.t-online.de by mailout08.sul.t-online.com with smtp 
	id 1J0GTZ-0004Tl-03; Thu, 06 Dec 2007 14:09:13 +0100
Received: from localhost
	(ZGW2emZOZhg2rT8MetBuYkGzbBLjUzixt+opthFghh0zlT9F6SDyK-KWAZGDmA5gl+@[172.20.101.250])
	by fwd30.aul.t-online.de
	with esmtp id 1J0GSn-0Jre3U0; Thu, 6 Dec 2007 14:08:25 +0100
MIME-Version: 1.0
In-Reply-To: <20071206121504.GF13758@thorin>
References: <473A0C32.5000001@t-online.de> <20071206121504.GF13758@thorin>
Date: Thu, 06 Dec 2007 14:08:25 +0100
Errors-To: "Christian Franke" <Christian.Franke@t-online.de>
To: "The development of GRUB 2" <grub-devel@gnu.org>
X-UMS: email
X-Mailer: TOI Kommunikationscenter V9-1-3
From: "Christian Franke" <Christian.Franke@t-online.de>
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: 7bit
Message-ID: <1J0GSn-0Jre3U0@fwd30.aul.t-online.de>
X-ID: ZGW2emZOZhg2rT8MetBuYkGzbBLjUzixt+opthFghh0zlT9F6SDyK-KWAZGDmA5gl+@t-dialin.net
X-TOI-MSGID: cb408212-996e-491b-ac02-826cf248c57b
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 3)
Subject: Re: [PATCH] mkdevicemap for Cygwin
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
X-List-Received-Date: Thu, 06 Dec 2007 13:09:21 -0000

Robert Millan wrote:
> > ...
> > Yes, it would work now, because the patch also fixes this bug :-) 
> 
> Ok, so in that case you don't need...
> 
> > +#ifndef __CYGWIN__
> > static void
> > get_ide_disk_name (char *name, int unit)
> > {
> > @@ -213,6 +217,7 @@ get_ide_disk_name (char *name, int unit)
> > *name = 0;
> > #endif
> > }
> > +#endif /* __CYGWIN__ */
> > 
> > [...]
> > +#ifndef __CYGWIN__
> > /* IDE disks.  */
> > for (i = 0; i < 8; i++)
> > {
> > @@ -431,6 +440,7 @@ make_device_map (const char *device_map,
> > num_hd++;
> > }
> > }
> > +#endif /* __CYGWIN__ */
> 
> ...because you already fixed the problem in:
> 
> > -  /* If DEVICE is empty, just return 1.  */
> > +  /* If DEVICE is empty, just return error.  */
> > if (*device == 0)
> > -    return 1;
> > -
> > +    return 0;
> 
> ?

Yes. I you want this alternative instead, and there are no other issues
with this patch, I'm happy to post a new version.

Christian





