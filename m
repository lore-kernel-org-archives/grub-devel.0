Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N7WvK-0004Ny-2J
	for mharc-grub-devel@gnu.org; Mon, 09 Nov 2009 11:16:58 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N7WvI-0004N0-8Z
	for grub-devel@gnu.org; Mon, 09 Nov 2009 11:16:56 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N7WvH-0004MC-8V
	for grub-devel@gnu.org; Mon, 09 Nov 2009 11:16:55 -0500
Received: from [199.232.76.173] (port=37579 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N7WvG-0004M3-R4
	for grub-devel@gnu.org; Mon, 09 Nov 2009 11:16:54 -0500
Received: from fg-out-1718.google.com ([72.14.220.155]:4057)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <hramrach@gmail.com>) id 1N7WvG-0001Jq-3W
	for grub-devel@gnu.org; Mon, 09 Nov 2009 11:16:54 -0500
Received: by fg-out-1718.google.com with SMTP id e21so718948fga.12
	for <grub-devel@gnu.org>; Mon, 09 Nov 2009 08:16:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:from:date:x-google-sender-auth:message-id:subject:to
	:content-type:content-transfer-encoding;
	bh=7ZwVxmZ6IHR8/JtZLjvOXNA0y813psENfShbguO8uHE=;
	b=CNUqQkgRGmLLDxmpeLC1/8gT7y9dEqf1wtJXj6V84GAxbaaagu7Uz5NNSkdwrfLO73
	Nle25OEX0xu6Nj3kdunfVBxnoKT0DbAT3SbmxGyb7x84XmT/UzzggSfl9P7ZTRq0hNm5
	9iH07IEzy4rtj/1E81sYopJl5lU2xSLmMfe2U=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:from:date
	:x-google-sender-auth:message-id:subject:to:content-type
	:content-transfer-encoding;
	b=nAsaeOb0/CBVikbGleU8r3pnjVFjyyT9q5a1EgNKsYad8Tl9uBkB5osVGd2bR5ZXHh
	oblqG0PN5iarrVEphpDI/7vkXlHme/hsAv7vO+QgOxLh3ascuTfeNKotLgszyLdNZg1N
	CyKZ1iv/JQH4jGeZLUKckB0ZgmDnUkcpPP6Ew=
MIME-Version: 1.0
Sender: hramrach@gmail.com
Received: by 10.86.237.18 with SMTP id k18mr8356868fgh.51.1257783413112; Mon, 
	09 Nov 2009 08:16:53 -0800 (PST)
In-Reply-To: <20091109160201.GA4584@thorin>
References: <20091022203206.GA6773@thorin> <4AE1C046.8000404@gmail.com> 
	<20091024123656.GA28987@thorin> <4AE38810.3040707@gmail.com> 
	<20091108161342.GA6803@thorin>
	<a5d587fb0911090749t65d5a45aobcda29475971c6d@mail.gmail.com> 
	<20091109160201.GA4584@thorin>
From: Michal Suchanek <hramrach@centrum.cz>
Date: Mon, 9 Nov 2009 17:16:33 +0100
X-Google-Sender-Auth: 4226b11705b0ca2c
Message-ID: <a5d587fb0911090816l29a3f921ja1cf03f6a51e0eaa@mail.gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Bazaar as main repository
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
X-List-Received-Date: Mon, 09 Nov 2009 16:16:56 -0000

2009/11/9 Robert Millan <rmh@aybabtu.com>:
> On Mon, Nov 09, 2009 at 04:49:58PM +0100, Michal Suchanek wrote:
>> 2009/11/8 Robert Millan <rmh@aybabtu.com>:
>> >
>> > Hi,
>> >
>> > Vladimir would like to do this move; =C2=A0I would like too, and can o=
nly assume
>> > that Colin Watson would be satisfied with it.
>> >
>> > So far nobody protested, and we finally sorted out the corruption prob=
lems.
>> >
>> > I stop resyncing with SVN now. =C2=A0All developers are encouraged to =
commit
>> > directly to Bazaar (either trunk, experimental or personal branch depe=
nding
>> > on the nature of changes).
>>
>> Hello,
>>
>> is there a tool similar to git-svn that would import bzr repository into=
 git?
>
> I think there is, but I'll let someone who knows better reply on that.
>
>> Or will the be the bzr development mirrored in the svn repository?
>
> No plans for that.
>
>> brz is very obscure system and even if it's good it may be hard to get
>> started with.
>
> Can you be more specific? =C2=A0I've only used it for a few weeks, and le=
t aside
> the problems related to svn->bzr conversion or bzr+ssh:// interaction, I
> found it very easy to figure out.
>

At the very least there is the problem of existing git branches/local
repositories.

Thanks

Michal


