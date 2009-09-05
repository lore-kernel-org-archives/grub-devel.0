Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mk2MP-00012m-3B
	for mharc-grub-devel@gnu.org; Sat, 05 Sep 2009 16:59:49 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mk2MM-000111-8d
	for grub-devel@gnu.org; Sat, 05 Sep 2009 16:59:46 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mk2MH-0000wg-Gp
	for grub-devel@gnu.org; Sat, 05 Sep 2009 16:59:45 -0400
Received: from [199.232.76.173] (port=56977 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mk2MH-0000wX-C2
	for grub-devel@gnu.org; Sat, 05 Sep 2009 16:59:41 -0400
Received: from mail-bw0-f220.google.com ([209.85.218.220]:59262)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1Mk2MG-0002l6-SE
	for grub-devel@gnu.org; Sat, 05 Sep 2009 16:59:41 -0400
Received: by bwz20 with SMTP id 20so1403288bwz.42
	for <grub-devel@gnu.org>; Sat, 05 Sep 2009 13:59:38 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=k6YtbHLi9m3av3PFKqSN7l24ClYRDWE4QNf0K6rd+pM=;
	b=YrPKMqRrrdtGa/Mb294d16js0Cjs0e3p+Lsk5Qid0lhn5JRmQ3HyVZy/omP5+7kYtp
	TBuBB7Bwb/djfPk5yRAd8KRirAzw7RJGc0J5BbF3dBrajZsuifGEqc0fMmYaHB2Pj9vv
	50mqyzHGjTfg+NXqtW29/bxOC4Plk2UDfY6mk=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=UjmB9qyzigar7zFdd656fyTMLfvS7D3rwonlX2BbxyMzqBLcPkoco3wmhJX+j6nFB9
	16ruDgdAsoFkVlWLmFsHfhRIf9idU4r6Ox/2ZMOyo8C4sKLGl18qvZf/Tf9FJ+0lssvd
	XkF1BP3czQjPivr6m6dLYq49frQsFH880qWaQ=
MIME-Version: 1.0
Received: by 10.204.34.208 with SMTP id m16mr10454996bkd.47.1252184378158; 
	Sat, 05 Sep 2009 13:59:38 -0700 (PDT)
In-Reply-To: <20090905203158.GB14485@thorin>
References: <A0F6CD8D-6607-43E6-8299-4F7B8045F47A@zetam.org>
	<20090810114103.GG9344@thorin>
	<d7ead6de0908221100r6d51bf63pff37697b5763c5e4@mail.gmail.com>
	<d7ead6de0908281029g33910217r33ac9a10bd5f8d3b@mail.gmail.com>
	<A7A1EA35-A1C7-4E33-85F9-6D6B26DBA606@zetam.org>
	<20090901114643.GB25290@thorin>
	<d7ead6de0909031433n5029a7c4obebe520e71108536@mail.gmail.com>
	<20090904115930.GB6825@thorin>
	<a5d587fb0909050617l15e987a0n2d430d0ab2394cae@mail.gmail.com>
	<20090905203158.GB14485@thorin>
Date: Sat, 5 Sep 2009 22:59:38 +0200
Message-ID: <d7ead6de0909051359u7d14c8d5i54c3a825384a4a46@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Report: compil error on OSX for target=i386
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
X-List-Received-Date: Sat, 05 Sep 2009 20:59:46 -0000

On Sat, Sep 5, 2009 at 10:31 PM, Robert Millan<rmh@aybabtu.com> wrote:
> On Sat, Sep 05, 2009 at 03:17:58PM +0200, Michal Suchanek wrote:
>>
>> Still the time and space required to build GCC is much larger than
>> that required for building grub. The OS X platform is somewhat exotic
>> because it uses different object format and non-gnu linker so it is
>> more likely there will be issues with building GCC. Since the time I
>> tried GCC is no longer self-containded but relies on additional
>> libraries that have to be installed separately so the user has to
>> compile several interdependent packages from source which certainly
>> requires more planning than just building a single package.
>
> Is there no simple mechanism for installing software on MacOS ? =A0E.g. o=
n
> Debian one would just use apt-get. =A0I heard about the Fink project,
> although I haven't used it myself.
>
MacOSX has "software package" which is technically similar to .deb but
no repositories. Apple's gcc is shipped on installation DVDs and as
such is ready-available to the user.
From third-hand reports I have an information that macports package
GCC but not GNU binutils. I made the whole apple 's CC port in
response to a report by potential developper than he didn't succeed to
install required packages even after long fiddling with macports
Ruby and autoconf is shipped as a part of normal development tools
package (available on OSX install DVD among other places)
>> The question here is if grub is supposed to be compatible with GNU
>> systems only
>
> We don't have this constraint. =A0It's fine to support non-GNU systems. =
=A0But
> as a GNU project, I think it's normal that some of our dependencies are
> GNU software.
>
Yes but you can't force user to install more GNU than he wants. If
supporting Apple's CC gets in the way of developpement I'll say
ditching its support is a natural step. But I don't ask to hold back
any code nor to test Every build with Apple's CC or maintain its
support. Just accept simple fixes for it if it doesn't affect other
systems


--=20
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git


