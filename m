Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mr7oV-0000uk-82
	for mharc-grub-devel@gnu.org; Fri, 25 Sep 2009 06:14:07 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mr7oS-0000ss-Qy
	for grub-devel@gnu.org; Fri, 25 Sep 2009 06:14:04 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mr7oM-0000pT-V2
	for grub-devel@gnu.org; Fri, 25 Sep 2009 06:14:03 -0400
Received: from [199.232.76.173] (port=38093 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mr7oM-0000pH-Ir
	for grub-devel@gnu.org; Fri, 25 Sep 2009 06:13:58 -0400
Received: from mail-fx0-f205.google.com ([209.85.220.205]:36980)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <hramrach@gmail.com>) id 1Mr7oM-0007ti-7m
	for grub-devel@gnu.org; Fri, 25 Sep 2009 06:13:58 -0400
Received: by fxm1 with SMTP id 1so2042905fxm.31
	for <grub-devel@gnu.org>; Fri, 25 Sep 2009 03:13:57 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:date:x-google-sender-auth:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=n4l6Fq/Rt8XyzNd425hZpPKyQUiqXTGws4NaeHq0pPA=;
	b=rJwq0V/Pr48auI7+WwSQpCgoOO9HUWENfk6ZES/58bJZYwk94HcMFV4YpZZo96ksbh
	TqNUoz6QfAHQFiCdShQyfgpQ9WCWGHkpEqidA8HkkYikDBU3qS09gJPAbkhB0CNh+R3e
	WesaaJ34z+boSSGnV7F5XpR1bJBVpTZqu7P+s=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	b=YLJnOE/qAUkpJg45MM2hfqbMCNentzSvCJL0R66foAFbtaLKPZ2V+BkNb+ji/IEf9+
	n1bZLC3oSByyOAuOh4uep6is9kv4yFPQwHieWZX1mv5HgRPdACPAdlfTGvY4J0oZIZR0
	eHd3fclUFjSzT2/v7QwUFFOmzT+PcMREI3qDA=
MIME-Version: 1.0
Sender: hramrach@gmail.com
Received: by 10.86.226.32 with SMTP id y32mr774442fgg.77.1253873636879; Fri, 
	25 Sep 2009 03:13:56 -0700 (PDT)
In-Reply-To: <ca0f59980909250302v5b8064f9jf05e2b31ed3d8dcd@mail.gmail.com>
References: <ca0f59980909161355h35df69a8ra32ccc3b4b06a41f@mail.gmail.com>
	<ca0f59980909240151s741421b1wcceac97ee14eb89@mail.gmail.com>
	<a5d587fb0909240240n20ce3eb6t78a05f102b7db539@mail.gmail.com>
	<ca0f59980909240331u3ec9b3b8ob5a2c15a79640035@mail.gmail.com>
	<a5d587fb0909241500wed0bdadi21f9fa711b7347cf@mail.gmail.com>
	<ca0f59980909250100w1069383dw9c0cbef2a63a5216@mail.gmail.com>
	<a5d587fb0909250200o2361d493oae57d31fa4091504@mail.gmail.com>
	<ca0f59980909250212o198b66aeo519690e0a4ff9471@mail.gmail.com>
	<a5d587fb0909250246k26d32f47kb6b13e4a15016cb@mail.gmail.com>
	<ca0f59980909250302v5b8064f9jf05e2b31ed3d8dcd@mail.gmail.com>
Date: Fri, 25 Sep 2009 12:13:56 +0200
X-Google-Sender-Auth: 129e25f22d7b8780
Message-ID: <a5d587fb0909250313l7619ade4u1ffe73c0a145779a@mail.gmail.com>
From: Michal Suchanek <hramrach@centrum.cz>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [GITGRUB] New menu interface (implementation)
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
X-List-Received-Date: Fri, 25 Sep 2009 10:14:05 -0000

2009/9/25 Bean <bean123ch@gmail.com>:
> On Fri, Sep 25, 2009 at 5:46 PM, Michal Suchanek <hramrach@centrum.cz> wr=
ote:
>> 2009/9/25 Bean <bean123ch@gmail.com>:
>>> On Fri, Sep 25, 2009 at 5:00 PM, Michal Suchanek <hramrach@centrum.cz> =
wrote:
>>>> If I understand it correctly this means that a panel is a bunch of
>>>> cells which are laid out horizontally and at some random point (but at
>>>> most after max_columns cells) a row break is inserted and the later
>>>> cells start in a new row.
>>>>
>>>> I would prefer a more deterministic approach: the panel is either one
>>>> column or one row (vertical or horizontal).
>>>> This should cover the common cases, real tables are seldom needed.
>>>
>>> Hi,
>>>
>>> But max_columns can cover both case,
>>>
>>> max_columns =3D 1
>>> one column
>>>
>>> max_columns =3D 1000 =C2=A0(or any big number)
>>> one row, we could also use special number -1 to indicate infinite
>>> number of widgets.
>>>
>>
>> OK, it does but it is quite confusing way of achieving that.
>>
>> What do the other possible values give you, though?
>>
>> If I set max_colums to 3 then I get rows of 1-3 cells,
>> non-deterministically. I can't say =C2=A0in what row or column a particu=
lar
>> cell will be. Is such layout useful for anything?
>
> Hi,
>
> If max_columns =3D 3, then every row has three widgets, except for the
> last one, which can have 1 or 2 widgets. We can draw n * 3 tables with
> it.
>

Then it should perhaps be called simply columns.

However, if you start with tables people will start with why doesn't
this have colspan/rowspan.

And I really can't imagine using tables in the boot menu. What for?

Thanks

Michal


