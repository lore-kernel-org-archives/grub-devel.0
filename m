Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mr7tr-0002HX-QH
	for mharc-grub-devel@gnu.org; Fri, 25 Sep 2009 06:19:39 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mr7tp-0002Gq-SK
	for grub-devel@gnu.org; Fri, 25 Sep 2009 06:19:37 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mr7tl-0002FE-SQ
	for grub-devel@gnu.org; Fri, 25 Sep 2009 06:19:37 -0400
Received: from [199.232.76.173] (port=44045 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mr7tl-0002F8-Kx
	for grub-devel@gnu.org; Fri, 25 Sep 2009 06:19:33 -0400
Received: from mail-px0-f178.google.com ([209.85.216.178]:62195)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1Mr7tl-0000Pn-51
	for grub-devel@gnu.org; Fri, 25 Sep 2009 06:19:33 -0400
Received: by pxi8 with SMTP id 8so3115125pxi.27
	for <grub-devel@gnu.org>; Fri, 25 Sep 2009 03:19:32 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=zD/tb/aDIpB/8QB8SP4y48qrmdSWoVLgri0Rgl6ObB8=;
	b=YFcY+b8LAuZA9TEcgao6QP2XXao1uCF+/lAxDq2wneJX4CvxSEIbF5ljN0hepjiNIJ
	SWEQslARnIP/vKG/MdCcBdwmcQSxOwfmgT8RzMnjxaCM7hs7FlJb3e5KXzqYD7KGV/FW
	aw7SDLpxgEv/boEIPa5pga4EugwXKdbLbfDyM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=bA9Byk0HKobfR0oySBJ76YL9OEAq1dN+X3wOYuxOjOxl/fEF1LjdJB5grzZlLM6jHZ
	5tsnHjfp4uPg2Lul/3BvsIi1Iq9TlWovY8cTp2A9ErfUPbpZr05J51WFX+AO2GMIbCfz
	3s38FrMWNnXxMVIi+qXCL7z55PtzAMd8HNSTk=
MIME-Version: 1.0
Received: by 10.140.170.4 with SMTP id s4mr270572rve.273.1253873972119; Fri, 
	25 Sep 2009 03:19:32 -0700 (PDT)
In-Reply-To: <a5d587fb0909250313l7619ade4u1ffe73c0a145779a@mail.gmail.com>
References: <ca0f59980909161355h35df69a8ra32ccc3b4b06a41f@mail.gmail.com>
	<a5d587fb0909240240n20ce3eb6t78a05f102b7db539@mail.gmail.com>
	<ca0f59980909240331u3ec9b3b8ob5a2c15a79640035@mail.gmail.com>
	<a5d587fb0909241500wed0bdadi21f9fa711b7347cf@mail.gmail.com>
	<ca0f59980909250100w1069383dw9c0cbef2a63a5216@mail.gmail.com>
	<a5d587fb0909250200o2361d493oae57d31fa4091504@mail.gmail.com>
	<ca0f59980909250212o198b66aeo519690e0a4ff9471@mail.gmail.com>
	<a5d587fb0909250246k26d32f47kb6b13e4a15016cb@mail.gmail.com>
	<ca0f59980909250302v5b8064f9jf05e2b31ed3d8dcd@mail.gmail.com>
	<a5d587fb0909250313l7619ade4u1ffe73c0a145779a@mail.gmail.com>
Date: Fri, 25 Sep 2009 18:19:32 +0800
Message-ID: <ca0f59980909250319j48350caahc7f509ab25e4eaa1@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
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
X-List-Received-Date: Fri, 25 Sep 2009 10:19:38 -0000

On Fri, Sep 25, 2009 at 6:13 PM, Michal Suchanek <hramrach@centrum.cz> wrot=
e:
> 2009/9/25 Bean <bean123ch@gmail.com>:
>> On Fri, Sep 25, 2009 at 5:46 PM, Michal Suchanek <hramrach@centrum.cz> w=
rote:
>>> 2009/9/25 Bean <bean123ch@gmail.com>:
>>>> On Fri, Sep 25, 2009 at 5:00 PM, Michal Suchanek <hramrach@centrum.cz>=
 wrote:
>>>>> If I understand it correctly this means that a panel is a bunch of
>>>>> cells which are laid out horizontally and at some random point (but a=
t
>>>>> most after max_columns cells) a row break is inserted and the later
>>>>> cells start in a new row.
>>>>>
>>>>> I would prefer a more deterministic approach: the panel is either one
>>>>> column or one row (vertical or horizontal).
>>>>> This should cover the common cases, real tables are seldom needed.
>>>>
>>>> Hi,
>>>>
>>>> But max_columns can cover both case,
>>>>
>>>> max_columns =3D 1
>>>> one column
>>>>
>>>> max_columns =3D 1000 =A0(or any big number)
>>>> one row, we could also use special number -1 to indicate infinite
>>>> number of widgets.
>>>>
>>>
>>> OK, it does but it is quite confusing way of achieving that.
>>>
>>> What do the other possible values give you, though?
>>>
>>> If I set max_colums to 3 then I get rows of 1-3 cells,
>>> non-deterministically. I can't say =A0in what row or column a particula=
r
>>> cell will be. Is such layout useful for anything?
>>
>> Hi,
>>
>> If max_columns =3D 3, then every row has three widgets, except for the
>> last one, which can have 1 or 2 widgets. We can draw n * 3 tables with
>> it.
>>
>
> Then it should perhaps be called simply columns.
>
> However, if you start with tables people will start with why doesn't
> this have colspan/rowspan.
>
> And I really can't imagine using tables in the boot menu. What for?

Hi,

For example, we can use large icon to represent boot item, like those
in rEFIt. In this case, we might want to limit the items per line so
that the menu won't get too width. In this case, we can set something
like max_columns =3D 5. If it has more than 5 icons, it would start in
the second row.


--=20
Bean

gitgrub home: http://github.com/grub/grub/
my fork page: http://github.com/bean123/grub/


