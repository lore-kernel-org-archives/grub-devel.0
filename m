Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1U64I3-0005iW-Oo
	for mharc-grub-devel@gnu.org; Thu, 14 Feb 2013 14:16:15 -0500
Received: from eggs.gnu.org ([208.118.235.92]:60804)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <psusi@ubuntu.com>) id 1U64Hz-0005gt-KQ
	for grub-devel@gnu.org; Thu, 14 Feb 2013 14:16:14 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <psusi@ubuntu.com>) id 1U64Hu-0007pO-Ri
	for grub-devel@gnu.org; Thu, 14 Feb 2013 14:16:11 -0500
Received: from cdptpa-omtalb.mail.rr.com ([75.180.132.120]:48781)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <psusi@ubuntu.com>) id 1U5zx5-0003Fz-53
	for grub-devel@gnu.org; Thu, 14 Feb 2013 09:38:19 -0500
X-Authority-Analysis: v=2.0 cv=R9WB6KtX c=1 sm=0 a=/DbS/tiKggfTkRRHPZEB4g==:17
	a=Qsx_du5GiBkA:10 a=qvxnG7FKX0EA:10 a=S1A5HrydsesA:10
	a=8nJEP1OIZ-IA:10 a=fxJcL_dCAAAA:8 a=zRB_BeqRzPwA:10
	a=QfKxxUxMAAAA:8 a=Z_1S6s8LqTZBCHfUpKcA:9 a=wPNLvfGTeEIA:10
	a=/DbS/tiKggfTkRRHPZEB4g==:117
X-Cloudmark-Score: 0
X-Authenticated-User: 
X-Originating-IP: 67.78.168.186
Received: from [67.78.168.186] ([67.78.168.186:49432] helo=[10.1.1.235])
	by cdptpa-oedge02.mail.rr.com (envelope-from <psusi@ubuntu.com>)
	(ecelerity 2.2.3.46 r()) with ESMTP
	id 83/FA-22260-9D6FC115; Thu, 14 Feb 2013 14:38:18 +0000
Message-ID: <511CF6D9.3080406@ubuntu.com>
Date: Thu, 14 Feb 2013 09:38:17 -0500
From: Phillip Susi <psusi@ubuntu.com>
User-Agent: Mozilla/5.0 (Windows NT 6.1;
	rv:17.0) Gecko/20130107 Thunderbird/17.0.2
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Hardening the LVM support
References: <5107992E.60307@redhat.com>
In-Reply-To: <5107992E.60307@redhat.com>
X-Enigmail-Version: 1.5
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 75.180.132.120
Cc: Peter Rajnoha <prajnoha@redhat.com>
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 14 Feb 2013 19:16:14 -0000

-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA1

On 1/29/2013 4:41 AM, Peter Rajnoha wrote:
> Currently, the lvm module seems to recognize striped/linear, raid
> and mirror segment types. As I was looking at the code, I noticed a
> few things that would require looking at. Most notably, it's about
> LVM metadata handling where the parser used in the grub module can
> handle only a subset of what the LVM metadata parser can recognize
> and digest. If any changes are made in the LVM, this could end up
> with errors on the grub module side as a consequence and thus
> causing inability to boot such a system. The possible problems that
> might appear is about handling whitespaces, metadata field order
> processing (the grub module seems to be expecting the fields to be
> in one concrete order which might not be the case all the time),
> also there's missing checksumming (to check whether metadata are
> not corrupted in some way) or processing any new flags we might add
> and which might be usefull when processing such devices and which
> might help grub to process the metadata in a more reliable and
> effective way.
> 
> So the question is whether you are OK with reviewing this code with
> us thouroughly and then doing all the necessary changes that would
> make this solution more robust and error-prone?

I'm sure a patch would be welcome.

> Now, for starters, thinking about the metadata parser and all the
> checks needed, we would like to provide a simple library that grub
> could use/link with. Such a solution would remove the duplication
> of the work done on these parts and we will always have the proper
> code to reflect any changes done in the LVM code or any
> enhancements we might come up with and that grub can directly make
> use of through the interface we would provide (and its use won't be
> bound to grub only, it could be reused in other projects as well).

I think this might be a bit overkill.  The code to parse the metadata
isn't complex, and isn't really likely to change, so it's probably not
worth making a library for.  It may be nice though to make sure it is
just a straight copy of the code from lvm to the grub module, so that
if there are changes in the future, the same patch can be applied to grub.

> An alternative solution might be for the grub to export an
> interface for creating modules "externally" so LVM upstream can
> make use of that and provide the module based on this interface. As
> it seems there's no support for this in grub yet (the modules are
> all created directly by grub team), is there any plan for
> supporting externally built modules in the future, if possible at
> all?

The ABI is not fixed so no, it is not possible to create an external
module since any time you build a new version of the kernel, it may
break the ability to load such a module.

> The aim is simply to move the responsibility for the LVM metadata
> parsing and checking to LVM directly so LVM would maintain that and
> take full responsibility for it. At the moment, it seems the first
> suggestion would work the best (LVM team providing the interface
> for processing LVM volumes and then the lvm grub module linking
> with this interface).

Parsing the metadata and "processing" the volumes are two different
things.  LVM is going to be using all sorts of LVM only code to
manipulate device-mapper and handle things like merging snapshots.
None of this applies to grub.  Once the metadata is parsed, grub just
sets up diskfilter structures to identify the mapping between logical
and physical sectors.


-----BEGIN PGP SIGNATURE-----
Version: GnuPG v2.0.17 (MingW32)
Comment: Using GnuPG with Thunderbird - http://www.enigmail.net/

iQEcBAEBAgAGBQJRHPbZAAoJEJrBOlT6nu75d98H/0t4Z9hClsdHXIrlzWxma94f
sy00+St3HpJLVluYhDoZVds38CKT0rB0O00652pWKYT3eQLDVPKPCissv7t6pgdq
HeZcbSNIS/6IXxmRemuikkL69PJkeZ9NCnhYEvc+X7Hc7JIAPljr0KHVe2QoB0VW
IL2xyXz/Z3sTYXJcJ8iJIMMg3yaaGBRNTr6RVo4nvYYqJ5nWBHcYNUCbp4Wia5vd
sLqotzYHcjamMNei8xj20QThXZ7hqfWNqrg+DtW2XAckxn9ATpJusU68WupfYNPA
rgOMs15n9YUgm/a+xenEpolN/wFgbLH5arhDN9okUUL6gBSbaSakBfDj008b+pc=
=YdJT
-----END PGP SIGNATURE-----

