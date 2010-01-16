Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NVwAQ-0006h2-OR
	for mharc-grub-devel@gnu.org; Fri, 15 Jan 2010 19:05:26 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NVwAP-0006fi-1U
	for grub-devel@gnu.org; Fri, 15 Jan 2010 19:05:25 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NVwAK-0006cD-5P
	for grub-devel@gnu.org; Fri, 15 Jan 2010 19:05:24 -0500
Received: from [199.232.76.173] (port=33692 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NVwAK-0006c4-1a
	for grub-devel@gnu.org; Fri, 15 Jan 2010 19:05:20 -0500
Received: from mail-qy0-f178.google.com ([209.85.221.178]:47324)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <jordan.uggla@gmail.com>) id 1NVwAJ-0001U8-DU
	for grub-devel@gnu.org; Fri, 15 Jan 2010 19:05:19 -0500
Received: by qyk8 with SMTP id 8so956510qyk.24
	for <grub-devel@gnu.org>; Fri, 15 Jan 2010 16:05:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:from:date:message-id:subject:to:content-type
	:content-transfer-encoding;
	bh=C35YOk3D9uG/BbbZLb6zGG2/x7KVesXN0eMzbb7yCrY=;
	b=wxm+dCg3PmAd6qo41zgcfilWKcPoCgNK3pkH4IaD1LcFHgXnuaULTTap5wiIlBJ5rD
	SX7I1BNJLTchAxNT5MRsS7jDmXp0XJjUrEZGgFXG7hvMFrp8sQFbY7WxOTq//qsRWF4v
	e2W1AjZz8e3SHt1IGDfrJyAqrjNE8T7rWRxLc=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:content-type:content-transfer-encoding;
	b=v25uz+1F/24FKqHCpE3pBiXznlGDe7oGfAW1kopr6X9Q+B78QFIsK35QuHOfqC6VD4
	8i0kqdSoUMkDKsR+fgp/QfUmvpZT/o/kN0o3ejxe7vLXHM4TkBdIZiiJ+8hIRRvCCzq8
	LjSfw6pUauCzS6nXcfNmE1lSnDrD152l1Pruc=
MIME-Version: 1.0
Received: by 10.220.122.11 with SMTP id j11mr1976659vcr.22.1263600318130; Fri, 
	15 Jan 2010 16:05:18 -0800 (PST)
In-Reply-To: <9dd6c8711001151552q46e351ffq5cac9cfbabed6874@mail.gmail.com>
References: <4B4F88B0.8060009@web.de>
	<9dd6c8711001151552q46e351ffq5cac9cfbabed6874@mail.gmail.com>
From: Jordan Uggla <jordan.uggla@gmail.com>
Date: Fri, 15 Jan 2010 16:04:58 -0800
Message-ID: <9dd6c8711001151604i4f5da24bx1aa78f190439b7a1@mail.gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: lua 'grub.run' does not return message text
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
X-List-Received-Date: Sat, 16 Jan 2010 00:05:25 -0000

On Fri, Jan 15, 2010 at 3:52 PM, Jordan Uggla <jordan.uggla@gmail.com> wrot=
e:
> On Thu, Jan 14, 2010 at 1:12 PM, =A0<edgar.soldin@web.de> wrote:
>> When I run
>>
>> err,msg =3D grub.run("ls")
>>
>> only the variable err is filled with the exit code.
>> msg is still nil .. I saw documentation that grub.run is supposed to ret=
urn
>> the output in the second variable.
>>
>> I use lua from grub-extras repository
>> http://bzr.savannah.gnu.org/lh/grub-extras/
>> checked out yesterday.
>>
>> What am I doing wrong?
>>
>> Thanks .. ede
>>
>>
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> http://lists.gnu.org/mailman/listinfo/grub-devel
>>
>
> Looking briefly at the code, grub.run doesn't even attempt to return
> the error message ( though that might be a useful feature to add ).
> What documentation were you looking at?
>
> --
> Jordan Uggla ( Jordan_U on irc.freenode.net )
>

I forgot to mention, you can get the error message from the global
grub_errmsg after running grub.run(), but returning it would be a much
cleaner interface IMHO. It should be easy to also return the error
message but I am going to be very busy with other things until
February so I probably won't be able to work on it myself any time
soon.

--=20
Jordan Uggla ( Jordan_U on irc.freenode.net )


