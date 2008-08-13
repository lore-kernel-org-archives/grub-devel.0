Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KTDx5-00021Z-Cj
	for mharc-grub-devel@gnu.org; Wed, 13 Aug 2008 06:51:39 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KTDx3-0001yr-03
	for grub-devel@gnu.org; Wed, 13 Aug 2008 06:51:37 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KTDwz-0001up-0Q
	for grub-devel@gnu.org; Wed, 13 Aug 2008 06:51:36 -0400
Received: from [199.232.76.173] (port=39876 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KTDwy-0001uZ-Dg
	for grub-devel@gnu.org; Wed, 13 Aug 2008 06:51:32 -0400
Received: from aybabtu.com ([69.60.117.155]:47400)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1KTDwx-0004wR-Vc
	for grub-devel@gnu.org; Wed, 13 Aug 2008 06:51:32 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>) id 1KTDoi-00053s-8L
	for grub-devel@gnu.org; Wed, 13 Aug 2008 12:43:01 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1KTDvW-00065L-Eg
	for grub-devel@gnu.org; Wed, 13 Aug 2008 12:50:02 +0200
Date: Wed, 13 Aug 2008 12:50:02 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080813105002.GA23361@thorin>
References: <20080721180723.GC7501@pina.cat> <20080805120200.GA15143@pina.cat>
	<8763qfeh54.fsf@xs4all.nl> <20080806183131.GA5815@pina.cat>
	<87abfh9q5y.fsf@xs4all.nl>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <87abfh9q5y.fsf@xs4all.nl>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] Home-End keys in menu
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
X-List-Received-Date: Wed, 13 Aug 2008 10:51:37 -0000

On Wed, Aug 13, 2008 at 12:15:37PM +0200, Marco Gerards wrote:
> Hi,
> 
> Carles Pina i Estany <carles@pina.cat> writes:
> 
> [...]
> 
> > 2008-08-06  Carles Pina i Estany  <carles@pina.cat>
> >
> > 	* menu/normal.c (run_menu): Add Home and End keys in grub-menu.
> 
> 
> This looks fine to me at first sight.  Do others have problems with
> this?  Otherwise it can be committed.

Why don't we use PgUp / PgDn instead?  That's more intuitive.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


