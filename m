Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MMUBV-0003Z3-Q0
	for mharc-grub-devel@gnu.org; Thu, 02 Jul 2009 17:51:13 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MMUBU-0003YV-6V
	for grub-devel@gnu.org; Thu, 02 Jul 2009 17:51:12 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MMUBO-0003Y7-SY
	for grub-devel@gnu.org; Thu, 02 Jul 2009 17:51:10 -0400
Received: from [199.232.76.173] (port=49639 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MMUBO-0003Y4-LY
	for grub-devel@gnu.org; Thu, 02 Jul 2009 17:51:06 -0400
Received: from mail-ew0-f208.google.com ([209.85.219.208]:49464)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MMUBO-0005hE-6L
	for grub-devel@gnu.org; Thu, 02 Jul 2009 17:51:06 -0400
Received: by ewy4 with SMTP id 4so2473373ewy.42
	for <grub-devel@gnu.org>; Thu, 02 Jul 2009 14:51:05 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=IN+kLZJ/9eI7SkLKNMiYQXyNqfmDC5xMrFmB/Nc7Vus=;
	b=r2ANrQr9d5GMB8UdjUbZBNxd2RqyZDj4av40RLHmXR/uuQ3jDZOd6sspv7KGNwwQ/c
	71kifU2LAiUv9grE7LUaHjPmr25CCrMvs+zXUaqGunftXuqiiSut1i+NQmSKHYgE/ama
	GbUftLfvt4vmDfsp9wMp93MSuvqt0RrXeV0Yo=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=YtubJ4hLRnFVk6Cp7NHeIryiQGVs81vfir5hMElBluXiT/qfity1zFqecFvydOil/i
	DQh3KsZ9KuJpTgt931+1CxgSgMSEWmJv1jn3eRhmR0/ca1EJvmxIuWrPyugkhVWsUk+2
	BT7ZDlVwlQPD1sIMKu8+01dRl3a1DroNjm1vQ=
MIME-Version: 1.0
Received: by 10.210.116.14 with SMTP id o14mr589845ebc.97.1246571465067; Thu, 
	02 Jul 2009 14:51:05 -0700 (PDT)
In-Reply-To: <1246567148.20370.5.camel@mj>
References: <4A4D1670.3040709@t-online.de> <1246567148.20370.5.camel@mj>
Date: Thu, 2 Jul 2009 23:51:05 +0200
Message-ID: <d7ead6de0907021451n7ea43667k6c53aae590cd46b9@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] add a snapshot version string to GRUB title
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
X-List-Received-Date: Thu, 02 Jul 2009 21:51:13 -0000

On Thu, Jul 2, 2009 at 10:39 PM, Pavel Roskin<proski@gnu.org> wrote:
> On Thu, 2009-07-02 at 22:20 +0200, Christian Franke wrote:
>> Many "GNU GRUB =A0version 1.96" used in production are likely builds fro=
m
>> more recent SVN snapshots. It would (IMO) be useful to have some info
>> about the actual installed version.
>
> I can tell from my experience with other projects that such suggestions
> appear when there is not enough leadership in the project, and nobody
> cares about producing stable releases.
I personally care of making a stable release. Unfortunately I have no
such authority. Only Marco and Okuji have.
The usefulness of such patch isn't limited to semi-fix the lack of
stable release it's also useful for developers and testers to be sure
that new version was indeed installed
>
> It would be better to produce named prereleases or release candidates if
> we are not comfortable about releasing 1.97 right now.
1.97 is a pre-release anyway. The release would be 2.00
>
> --
> Regards,
> Pavel Roskin
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>



--=20
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git


