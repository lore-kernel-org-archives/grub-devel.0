Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KkKAs-0004Jj-B4
	for mharc-grub-devel@gnu.org; Mon, 29 Sep 2008 10:56:34 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KkKAq-0004HX-80
	for grub-devel@gnu.org; Mon, 29 Sep 2008 10:56:32 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KkKAo-0004Fh-Oy
	for grub-devel@gnu.org; Mon, 29 Sep 2008 10:56:31 -0400
Received: from [199.232.76.173] (port=54177 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KkKAo-0004Fb-HY
	for grub-devel@gnu.org; Mon, 29 Sep 2008 10:56:30 -0400
Received: from aybabtu.com ([69.60.117.155]:53631)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1KkKAo-0005Om-BY
	for grub-devel@gnu.org; Mon, 29 Sep 2008 10:56:30 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>) id 1KkJxs-0001q8-0E
	for grub-devel@gnu.org; Mon, 29 Sep 2008 16:43:08 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1KkK92-0003Ok-9D
	for grub-devel@gnu.org; Mon, 29 Sep 2008 16:54:40 +0200
Date: Mon, 29 Sep 2008 16:54:40 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080929145440.GA12979@thorin>
References: <20080823144313.GA24757@pina.cat> <20080830114315.GC16775@thorin>
	<20080905165932.GC5625@pina.cat> <20080927173752.GA23044@pina.cat>
	<20080928132626.GA23805@thorin> <20080928214102.GA5259@pina.cat>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20080928214102.GA5259@pina.cat>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] Warning if grub.cfg not found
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
X-List-Received-Date: Mon, 29 Sep 2008 14:56:32 -0000

On Sun, Sep 28, 2008 at 11:41:02PM +0200, Carles Pina i Estany wrote:
> 
> Hello,
> 
> On Sep/28/2008, Robert Millan wrote:
> > On Sat, Sep 27, 2008 at 07:37:52PM +0200, Carles Pina i Estany wrote:
> > > --- normal/main.c	(revision 1877)
> > > +++ normal/main.c	(working copy)
> > > @@ -230,7 +230,13 @@
> > >    /* Try to open the config file.  */
> > >    file = grub_file_open (config);
> > >    if (! file)
> > > -    return 0;
> > > +    {
> > 
> > This seems to include the possibility that file cannot be read simply because
> > it's not there.  Perhaps user intended so, and this shouldn't be reported as
> > an error.
> 
> Do you mean that we could change:
> +      grub_print_error ();
> 
> by "grub_print_warning"?
> 
> Or the whole point (warn the user if file is not there) is incorrect?
> 
> If user doesn't want a grub.cfg, he/she could "touch grub.cfg" and
> that's all, no?
> 
> If some user is miss-configuring Grub2 (pointing to an invalid device,
> partition, etc.) he will prefer to read "cannot find grub.cfg" than just
> see a shell (it's quite confusing, or it was for me when it happened :-)
> )

I think it's fine to tell the user about it, but without impliing that it
is an error.  E.g. something like "grub.cfg not found, falling back to xxx",
without waiting for user confirmation.

What does everyone else think about this?

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


