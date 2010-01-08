Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NTN46-0002lb-3N
	for mharc-grub-devel@gnu.org; Fri, 08 Jan 2010 17:12:18 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NTN45-0002l8-Ah
	for grub-devel@gnu.org; Fri, 08 Jan 2010 17:12:17 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NTN41-0002iq-PA
	for grub-devel@gnu.org; Fri, 08 Jan 2010 17:12:17 -0500
Received: from [199.232.76.173] (port=48209 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NTN41-0002ij-LZ
	for grub-devel@gnu.org; Fri, 08 Jan 2010 17:12:13 -0500
Received: from mail-fx0-f228.google.com ([209.85.220.228]:50521)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <richardvoigt@gmail.com>) id 1NTN41-0008GN-Am
	for grub-devel@gnu.org; Fri, 08 Jan 2010 17:12:13 -0500
Received: by fxm28 with SMTP id 28so11039810fxm.26
	for <grub-devel@gnu.org>; Fri, 08 Jan 2010 14:12:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=wgETrN5I+7BzN20WJHCTAYq/wD/iHQl4K85UZkDcFQI=;
	b=EJdyPoz1xSs32iYrkSP8ShcaqY+GUs5PDFNcMUy1KSyyBwHdBvWh4RORnXWzcrH7f8
	uI8VJrCvIRm6qfJWvqShxQMxRBM2lBEovjnTT23KpYnKHZLlo0AYyrTnoL7tO6bmuwqq
	yoRVF2Fe6ngM4lthm26KVeQKjpFQXsqXlpIZM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=J42Zc6Kk0wSBQRq+ZnB7uP9KebHKzXdOJ6zb+I9q6PBhNa1Zpwl3iHGV/MqYl/pk1w
	nWx234duqWULkhEznbpxwYh4+F4jsDS8dZPzD50GeWO4SCdUvh9hSfT8avc0VXkKHOTz
	3RPwkXwqYk5TxJn9N0h22r7lGScyGQ4f70iDM=
MIME-Version: 1.0
Received: by 10.239.168.153 with SMTP id k25mr557351hbe.68.1262988731397; Fri, 
	08 Jan 2010 14:12:11 -0800 (PST)
In-Reply-To: <20100107194031.GO12029@thorin>
References: <4B42D75C.9000404@gmail.com> <20100107194031.GO12029@thorin>
Date: Fri, 8 Jan 2010 16:12:11 -0600
Message-ID: <2e59e6971001081412k283f0640ye41e433f7cd4bf8c@mail.gmail.com>
From: "richardvoigt@gmail.com" <richardvoigt@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: GRUB Faq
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
X-List-Received-Date: Fri, 08 Jan 2010 22:12:17 -0000

On Thu, Jan 7, 2010 at 1:40 PM, Robert Millan <rmh@aybabtu.com> wrote:
> On Tue, Jan 05, 2010 at 12:08:28AM -0600, Bruce Dubbs wrote:
>> I've been working on grub.texi and I notice a reference to
>> http://www.gnu.org/software/grub/grub-faq.html. =C2=A0I will change that=
 to
>> grub-2-faq.en.html before I submit it.
>
> Actually, I'd rather ditch the old FAQ and replace it completely.
>
> In general, references to "GRUB 2" need to disappear from the website, wi=
ki
> and documentation. =C2=A0Now that GRUB Legacy is completely obsolete it's=
 not
> necessary to make the distinction in most contexts.

Development may have ended, but as long as there is a single boot
device supported by GRUB legacy and not GRUB 2 (whether certain RAID
flavors, floppies, filesystems with small embedding area, etc) legacy
isn't obsolete.  And given the number of users who still have it
installed, I suggest that removing documentation for legacy is a
mistake.

Consider either:
(1) Moving the old FAQ to a new URL, and putting a link on the top of
the new FAQ.
or
(2) Adding a link to the GRUB 2 FAQ prominently on top of the GRUB
Legacy FAQ, which stays where it is.

The second option is probably better since there are anchors in the
page, allowing links from outside to specific parts of the page.
Replacing the page will break all such links.

>
> Would you be interested in adapting the website?
>
> --
> Robert Millan
>
> =C2=A0"Be the change you want to see in the world" -- Gandhi
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>


