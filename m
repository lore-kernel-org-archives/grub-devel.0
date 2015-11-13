Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZxFVC-0003Xt-4t
	for mharc-grub-devel@gnu.org; Fri, 13 Nov 2015 09:38:58 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:35238)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ZxFV6-0003Rn-Hf
	for grub-devel@gnu.org; Fri, 13 Nov 2015 09:38:54 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ZxFV4-0008Qw-7A
	for grub-devel@gnu.org; Fri, 13 Nov 2015 09:38:52 -0500
Received: from mail-wm0-x235.google.com ([2a00:1450:400c:c09::235]:35631)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ZxFV3-0008Qn-R1
	for grub-devel@gnu.org; Fri, 13 Nov 2015 09:38:50 -0500
Received: by wmdw130 with SMTP id w130so31587877wmd.0
	for <grub-devel@gnu.org>; Fri, 13 Nov 2015 06:38:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type;
	bh=TBVwrglW2mGeRHcac0ArvS1AM0kUfUOjTIlwycaXHJM=;
	b=vZIraTUGdj57IjEbExOXSvsW6tZWBrbTrHnFsTOQk2Nyd6Mi6UxCIe6Wk4vh7EyhQZ
	yRZvOJbNW7JrX6ylYyT94u7ej0DqL33tSXxDNwe7lqVJl9XHuVW0W1vtnWdWn49sD2Dg
	s9W39/TLCajQHSf+67F6v5hH8de/6rW3h3m2zJr1m1HQgwvu+ym2Bz7993n+DdPu38NM
	DXclAjto0S6nKC93PgQIut7QKs1kEtMlW7p7qAUl0Z9aONPwE5fTrxzdZeA+cg4JI3d+
	/YHE5Dwdeo5yZg0V/dtcKjMOyz8OM+gnFtVEM22E2GoGlSoD7ulahl0G6xe0hXlwrYAx
	06lg==
MIME-Version: 1.0
X-Received: by 10.28.91.72 with SMTP id p69mr4350183wmb.49.1447425528732; Fri,
	13 Nov 2015 06:38:48 -0800 (PST)
Received: by 10.27.75.146 with HTTP; Fri, 13 Nov 2015 06:38:48 -0800 (PST)
Received: by 10.27.75.146 with HTTP; Fri, 13 Nov 2015 06:38:48 -0800 (PST)
In-Reply-To: <5645F3F9.7030405@fb.com>
References: <1447366056-3328165-1-git-send-email-jbacik@fb.com>
	<CAA91j0ULpi0EknUBRnPNDm+wNTKoTgYyakJeA+MTjxc_q55_AQ@mail.gmail.com>
	<5645F3F9.7030405@fb.com>
Date: Fri, 13 Nov 2015 15:38:48 +0100
Message-ID: <CAEaD8JMFVVzGr+5AumEa-UcyKVY7+fPgONciZDoPnR9_xKww9w@mail.gmail.com>
Subject: Re: [PATCH] efinet: check for broken firmware
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a114435b07aa23505246d044b
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c09::235
Cc: Andrey Borzenkov <arvidjaar@gmail.com>, kernel-team@fb.com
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
X-List-Received-Date: Fri, 13 Nov 2015 14:38:54 -0000

--001a114435b07aa23505246d044b
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Please try the patch currently used in Solaris flavour of GRUB. I think of
upstreaming their mnp driver
Le 13 nov. 2015 3:30 PM, "Josef Bacik" <jbacik@fb.com> a =C3=A9crit :

> On 11/13/2015 08:10 AM, Andrei Borzenkov wrote:
>
>> On Fri, Nov 13, 2015 at 1:07 AM, Josef Bacik <jbacik@fb.com> wrote:
>>
>>> The firmware bug I've been tracking down has been too extensive to work
>>> around
>>> effectively.  Basically once we switch to EXCLUSIVE everything is
>>> completely
>>> horked.  I can add a multicast filter but it's timing sensitive, so it
>>> has to be
>>> done at least 10 seconds after initialization for it to take place, and
>>> we have
>>> to continue to enable PROMISCUOUS_MULTICAST because otherwise we no
>>> longer get
>>> unicast traffic.  I discovered however that if we do not make the
>>> EXCLUSIVE
>>> switch over everything works fine.  So instead add a function that
>>> checks for
>>>
>>
>> Does your firmware use MNP at all?
>>
>>
> I was going to look into that today, with as much problems as SNP has bee=
n
> giving us I'm wondering if MNP works better.  I'm going to rig up a
> barebones MNP driver and see if it behaves better.  The question is how t=
o
> make us use MNP vs. SNP when it is supported, or to force us to go back t=
o
> SNP if MNP is fuuuuucked up.
>
> this broken firmware and uses GET_PROTOCOL instead of EXCLUSIVE.  This al=
so
>>> keeps the original protocol we use when scanning the cards and leaves t=
he
>>> initialization stuff for ->open.  Thanks,
>>>
>>> Signed-off-by: Josef Bacik <jbacik@fb.com>
>>> ---
>>>   grub-core/net/drivers/efi/efinet.c | 99
>>> ++++++++++++++++++--------------------
>>>   1 file changed, 46 insertions(+), 53 deletions(-)
>>>
>>> diff --git a/grub-core/net/drivers/efi/efinet.c
>>> b/grub-core/net/drivers/efi/efinet.c
>>> index c8f80a1..5a207fd 100644
>>> --- a/grub-core/net/drivers/efi/efinet.c
>>> +++ b/grub-core/net/drivers/efi/efinet.c
>>> @@ -156,59 +156,40 @@ get_card_packet (struct grub_net_card *dev)
>>>   static grub_err_t
>>>   open_card (struct grub_net_card *dev)
>>>   {
>>> -  grub_efi_simple_network_t *net;
>>> +  grub_efi_simple_network_t *net =3D dev->efi_net;
>>>
>>> -  /* Try to reopen SNP exlusively to close any active MNP protocol
>>> instance
>>> -     that may compete for packet polling
>>> -   */
>>> -  net =3D grub_efi_open_protocol (dev->efi_handle, &net_io_guid,
>>> -                               GRUB_EFI_OPEN_PROTOCOL_BY_EXCLUSIVE);
>>> -  if (net)
>>> +  if (net->mode->state =3D=3D GRUB_EFI_NETWORK_STOPPED)
>>> +    return grub_error (GRUB_ERR_NET_NO_CARD, "%s: card stopped",
>>> +                      dev->name);
>>> +
>>> +  if (net->mode->state =3D=3D GRUB_EFI_NETWORK_STARTED
>>> +      && efi_call_3 (net->initialize, net, 0, 0) !=3D GRUB_EFI_SUCCESS=
)
>>> +         return grub_error (GRUB_ERR_NET_NO_CARD, "%s: net initialize
>>> failed",
>>> +                            dev->name);
>>> +
>>> +  /* Enable hardware receive filters if driver declares support for it=
.
>>> +     We need unicast and broadcast and additionaly all nodes and
>>> +     solicited multicast for IPv6. Solicited multicast is per-IPv6
>>> +     address and we currently do not have API to do it so simply
>>> +     try to enable receive of all multicast packets or evertyhing in
>>> +     the worst case (i386 PXE driver always enables promiscuous too).
>>> +
>>> +     This does trust firmware to do what it claims to do.
>>> +    */
>>> +  if (net->mode->receive_filter_mask)
>>>       {
>>> -      if (net->mode->state =3D=3D GRUB_EFI_NETWORK_STOPPED
>>> -         && efi_call_1 (net->start, net) !=3D GRUB_EFI_SUCCESS)
>>> -       return grub_error (GRUB_ERR_NET_NO_CARD, "%s: net start failed"=
,
>>> -                          dev->name);
>>> -
>>> -      if (net->mode->state =3D=3D GRUB_EFI_NETWORK_STOPPED)
>>> -       return grub_error (GRUB_ERR_NET_NO_CARD, "%s: card stopped",
>>> -                          dev->name);
>>> -
>>> -      if (net->mode->state =3D=3D GRUB_EFI_NETWORK_STARTED
>>> -         && efi_call_3 (net->initialize, net, 0, 0) !=3D GRUB_EFI_SUCC=
ESS)
>>> -       return grub_error (GRUB_ERR_NET_NO_CARD, "%s: net initialize
>>> failed",
>>> -                          dev->name);
>>> -
>>> -      /* Enable hardware receive filters if driver declares support fo=
r
>>> it.
>>> -        We need unicast and broadcast and additionaly all nodes and
>>> -        solicited multicast for IPv6. Solicited multicast is per-IPv6
>>> -        address and we currently do not have API to do it so simply
>>> -        try to enable receive of all multicast packets or evertyhing i=
n
>>> -        the worst case (i386 PXE driver always enables promiscuous too=
).
>>> -
>>> -        This does trust firmware to do what it claims to do.
>>> -       */
>>> -      if (net->mode->receive_filter_mask)
>>> -       {
>>> -         grub_uint32_t filters =3D
>>> GRUB_EFI_SIMPLE_NETWORK_RECEIVE_UNICAST   |
>>> -
>>>  GRUB_EFI_SIMPLE_NETWORK_RECEIVE_BROADCAST |
>>> -
>>>  GRUB_EFI_SIMPLE_NETWORK_RECEIVE_PROMISCUOUS_MULTICAST;
>>> -
>>> -         filters &=3D net->mode->receive_filter_mask;
>>> -         if (!(filters &
>>> GRUB_EFI_SIMPLE_NETWORK_RECEIVE_PROMISCUOUS_MULTICAST))
>>> -           filters |=3D (net->mode->receive_filter_mask &
>>> -                       GRUB_EFI_SIMPLE_NETWORK_RECEIVE_PROMISCUOUS);
>>> +      grub_uint32_t filters =3D GRUB_EFI_SIMPLE_NETWORK_RECEIVE_UNICAS=
T
>>>  |
>>> +             GRUB_EFI_SIMPLE_NETWORK_RECEIVE_BROADCAST |
>>> +             GRUB_EFI_SIMPLE_NETWORK_RECEIVE_PROMISCUOUS_MULTICAST;
>>>
>>> -         efi_call_6 (net->receive_filters, net, filters, 0, 0, 0, NULL=
);
>>> -       }
>>> +      filters &=3D net->mode->receive_filter_mask;
>>> +      if (!(filters &
>>> GRUB_EFI_SIMPLE_NETWORK_RECEIVE_PROMISCUOUS_MULTICAST))
>>> +       filters |=3D (net->mode->receive_filter_mask &
>>> +                   GRUB_EFI_SIMPLE_NETWORK_RECEIVE_PROMISCUOUS);
>>>
>>> -      efi_call_4 (grub_efi_system_table->boot_services->close_protocol=
,
>>> -                 dev->efi_net, &net_io_guid,
>>> -                 grub_efi_image_handle, dev->efi_handle);
>>> -      dev->efi_net =3D net;
>>> +      efi_call_6 (net->receive_filters, net, filters, 0, 0, 0, NULL);
>>>       }
>>>
>>> -  /* If it failed we just try to run as best as we can */
>>>     return GRUB_ERR_NONE;
>>>   }
>>>
>>> @@ -278,12 +259,26 @@ grub_efinet_is_mac_device (struct grub_net_card
>>> *card)
>>>     return 0;
>>>   }
>>>
>>> +static grub_efi_uint32_t
>>> +grub_snp_attributes (void)
>>>
>>
>> Attributes? I'd say
>>
>> use_snp ? GRUB_EFI_OPEN_PROTOCOL_BY_EXCLUSIVE :
>> GRUB_EFI_OPEN_PROTOCOL_GET_PROTOCOL
>>
>> looks more readable.
>>
>> +{
>>> +  /* Some firmware will completely screw up the transition to exclusiv=
e
>>> SNP,
>>> +     doing things like not honoring receive filters or taking multiple
>>> seconds
>>> +     to make the switch over.  So don't bother using exclusive in this
>>> case.
>>> +   */
>>> +  if (!grub_memcmp(grub_efi_system_table->firmware_vendor, "A", 1) &&
>>> +      grub_efi_system_table->firmware_revision =3D=3D
>>> (grub_efi_uint32_t)262798)
>>>
>>
>> Well, I'm not thrilled by this check ... at least we need to compare
>> full firmware_vendor then.
>>
>>
> That is the full firmware_vendor for our firmware.  I suppose I should
> also do strlen(firmware_vendor) =3D=3D 1 && memcmp() to make sure it does=
n't
> just match something that starts with A, I can fix that up.
>
> +    return GRUB_EFI_OPEN_PROTOCOL_GET_PROTOCOL;
>>> +  return GRUB_EFI_OPEN_PROTOCOL_BY_EXCLUSIVE;
>>> +}
>>> +
>>>   static void
>>>   grub_efinet_findcards (void)
>>>   {
>>>     grub_efi_uintn_t num_handles;
>>>     grub_efi_handle_t *handles;
>>>     grub_efi_handle_t *handle;
>>> +  grub_efi_uint32_t attributes;
>>>     int i =3D 0;
>>>
>>>     /* Find handles which support the disk io interface.  */
>>> @@ -291,6 +286,9 @@ grub_efinet_findcards (void)
>>>                                      0, &num_handles);
>>>     if (! handles)
>>>       return;
>>> +
>>> +  attributes =3D grub_snp_attributes();
>>> +
>>>     for (handle =3D handles; num_handles--; handle++)
>>>       {
>>>         grub_efi_simple_network_t *net;
>>> @@ -319,8 +317,7 @@ grub_efinet_findcards (void)
>>>            && GRUB_EFI_DEVICE_PATH_SUBTYPE (parent) =3D=3D
>>> GRUB_EFI_MAC_ADDRESS_DEVICE_PATH_SUBTYPE)
>>>          continue;
>>>
>>> -      net =3D grub_efi_open_protocol (*handle, &net_io_guid,
>>> -                                   GRUB_EFI_OPEN_PROTOCOL_GET_PROTOCOL=
);
>>> +      net =3D grub_efi_open_protocol (*handle, &net_io_guid, attribute=
s);
>>>
>>
>> No, we cannot open exclusively here, it will destroy autocnfiguration
>> information we need later. You need to add conditional in open_card.
>>
>
> The autoconfig stuff still works later for me but I can change it back.
> Thanks,
>
> Josef
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--001a114435b07aa23505246d044b
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<p>Please try the patch currently used in Solaris flavour of GRUB. I think =
of upstreaming their mnp driver</p><div class=3D"gmail_quote">Le=C2=A013 no=
v. 2015 3:30 PM, &quot;Josef Bacik&quot; &lt;<a href=3D"mailto:jbacik@fb.co=
m">jbacik@fb.com</a>&gt; a =C3=A9crit=C2=A0:<br type=3D"attribution"><block=
quote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc=
 solid;padding-left:1ex">On 11/13/2015 08:10 AM, Andrei Borzenkov wrote:<br=
>
<blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1p=
x #ccc solid;padding-left:1ex">
On Fri, Nov 13, 2015 at 1:07 AM, Josef Bacik &lt;<a href=3D"mailto:jbacik@f=
b.com" target=3D"_blank">jbacik@fb.com</a>&gt; wrote:<br>
<blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1p=
x #ccc solid;padding-left:1ex">
The firmware bug I&#39;ve been tracking down has been too extensive to work=
 around<br>
effectively.=C2=A0 Basically once we switch to EXCLUSIVE everything is comp=
letely<br>
horked.=C2=A0 I can add a multicast filter but it&#39;s timing sensitive, s=
o it has to be<br>
done at least 10 seconds after initialization for it to take place, and we =
have<br>
to continue to enable PROMISCUOUS_MULTICAST because otherwise we no longer =
get<br>
unicast traffic.=C2=A0 I discovered however that if we do not make the EXCL=
USIVE<br>
switch over everything works fine.=C2=A0 So instead add a function that che=
cks for<br>
</blockquote>
<br>
Does your firmware use MNP at all?<br>
<br>
</blockquote>
<br>
I was going to look into that today, with as much problems as SNP has been =
giving us I&#39;m wondering if MNP works better.=C2=A0 I&#39;m going to rig=
 up a barebones MNP driver and see if it behaves better.=C2=A0 The question=
 is how to make us use MNP vs. SNP when it is supported, or to force us to =
go back to SNP if MNP is fuuuuucked up.<br>
<br>
<blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1p=
x #ccc solid;padding-left:1ex"><blockquote class=3D"gmail_quote" style=3D"m=
argin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
this broken firmware and uses GET_PROTOCOL instead of EXCLUSIVE.=C2=A0 This=
 also<br>
keeps the original protocol we use when scanning the cards and leaves the<b=
r>
initialization stuff for -&gt;open.=C2=A0 Thanks,<br>
<br>
Signed-off-by: Josef Bacik &lt;<a href=3D"mailto:jbacik@fb.com" target=3D"_=
blank">jbacik@fb.com</a>&gt;<br>
---<br>
=C2=A0 grub-core/net/drivers/efi/efinet.c | 99 ++++++++++++++++++----------=
----------<br>
=C2=A0 1 file changed, 46 insertions(+), 53 deletions(-)<br>
<br>
diff --git a/grub-core/net/drivers/efi/efinet.c b/grub-core/net/drivers/efi=
/efinet.c<br>
index c8f80a1..5a207fd 100644<br>
--- a/grub-core/net/drivers/efi/efinet.c<br>
+++ b/grub-core/net/drivers/efi/efinet.c<br>
@@ -156,59 +156,40 @@ get_card_packet (struct grub_net_card *dev)<br>
=C2=A0 static grub_err_t<br>
=C2=A0 open_card (struct grub_net_card *dev)<br>
=C2=A0 {<br>
-=C2=A0 grub_efi_simple_network_t *net;<br>
+=C2=A0 grub_efi_simple_network_t *net =3D dev-&gt;efi_net;<br>
<br>
-=C2=A0 /* Try to reopen SNP exlusively to close any active MNP protocol in=
stance<br>
-=C2=A0 =C2=A0 =C2=A0that may compete for packet polling<br>
-=C2=A0 =C2=A0*/<br>
-=C2=A0 net =3D grub_efi_open_protocol (dev-&gt;efi_handle, &amp;net_io_gui=
d,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0GRUB_EFI_OPEN_PROTOCOL_BY_EXCLUSIVE);=
<br>
-=C2=A0 if (net)<br>
+=C2=A0 if (net-&gt;mode-&gt;state =3D=3D GRUB_EFI_NETWORK_STOPPED)<br>
+=C2=A0 =C2=A0 return grub_error (GRUB_ERR_NET_NO_CARD, &quot;%s: card stop=
ped&quot;,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 dev-&gt;name);<br>
+<br>
+=C2=A0 if (net-&gt;mode-&gt;state =3D=3D GRUB_EFI_NETWORK_STARTED<br>
+=C2=A0 =C2=A0 =C2=A0 &amp;&amp; efi_call_3 (net-&gt;initialize, net, 0, 0)=
 !=3D GRUB_EFI_SUCCESS)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return grub_error (GRUB_ERR_NET_NO_CARD,=
 &quot;%s: net initialize failed&quot;,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 dev-&gt;name);<br>
+<br>
+=C2=A0 /* Enable hardware receive filters if driver declares support for i=
t.<br>
+=C2=A0 =C2=A0 =C2=A0We need unicast and broadcast and additionaly all node=
s and<br>
+=C2=A0 =C2=A0 =C2=A0solicited multicast for IPv6. Solicited multicast is p=
er-IPv6<br>
+=C2=A0 =C2=A0 =C2=A0address and we currently do not have API to do it so s=
imply<br>
+=C2=A0 =C2=A0 =C2=A0try to enable receive of all multicast packets or ever=
tyhing in<br>
+=C2=A0 =C2=A0 =C2=A0the worst case (i386 PXE driver always enables promisc=
uous too).<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0This does trust firmware to do what it claims to do.<b=
r>
+=C2=A0 =C2=A0 */<br>
+=C2=A0 if (net-&gt;mode-&gt;receive_filter_mask)<br>
=C2=A0 =C2=A0 =C2=A0 {<br>
-=C2=A0 =C2=A0 =C2=A0 if (net-&gt;mode-&gt;state =3D=3D GRUB_EFI_NETWORK_ST=
OPPED<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&amp;&amp; efi_call_1 (net-&gt;start, ne=
t) !=3D GRUB_EFI_SUCCESS)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0return grub_error (GRUB_ERR_NET_NO_CARD, &quot;=
%s: net start failed&quot;,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 dev-&gt;name);<br>
-<br>
-=C2=A0 =C2=A0 =C2=A0 if (net-&gt;mode-&gt;state =3D=3D GRUB_EFI_NETWORK_ST=
OPPED)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0return grub_error (GRUB_ERR_NET_NO_CARD, &quot;=
%s: card stopped&quot;,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 dev-&gt;name);<br>
-<br>
-=C2=A0 =C2=A0 =C2=A0 if (net-&gt;mode-&gt;state =3D=3D GRUB_EFI_NETWORK_ST=
ARTED<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&amp;&amp; efi_call_3 (net-&gt;initializ=
e, net, 0, 0) !=3D GRUB_EFI_SUCCESS)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0return grub_error (GRUB_ERR_NET_NO_CARD, &quot;=
%s: net initialize failed&quot;,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 dev-&gt;name);<br>
-<br>
-=C2=A0 =C2=A0 =C2=A0 /* Enable hardware receive filters if driver declares=
 support for it.<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 We need unicast and broadcast and additionaly =
all nodes and<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 solicited multicast for IPv6. Solicited multic=
ast is per-IPv6<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 address and we currently do not have API to do=
 it so simply<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 try to enable receive of all multicast packets=
 or evertyhing in<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 the worst case (i386 PXE driver always enables=
 promiscuous too).<br>
-<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 This does trust firmware to do what it claims =
to do.<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0*/<br>
-=C2=A0 =C2=A0 =C2=A0 if (net-&gt;mode-&gt;receive_filter_mask)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_uint32_t filters =3D GRUB_EFI_SIMPL=
E_NETWORK_RECEIVE_UNICAST=C2=A0 =C2=A0|<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0GRUB_EFI_SIMPLE_NETWORK_RECEIV=
E_BROADCAST |<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0GRUB_EFI_SIMPLE_NETWORK_RECEIV=
E_PROMISCUOUS_MULTICAST;<br>
-<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0filters &amp;=3D net-&gt;mode-&gt;receiv=
e_filter_mask;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (!(filters &amp; GRUB_EFI_SIMPLE_NETW=
ORK_RECEIVE_PROMISCUOUS_MULTICAST))<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0filters |=3D (net-&gt;mode-&gt;re=
ceive_filter_mask &amp;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0GRUB_EFI_SIMPLE_NETWORK_RECEIVE_PROMISCUOUS);<br>
+=C2=A0 =C2=A0 =C2=A0 grub_uint32_t filters =3D GRUB_EFI_SIMPLE_NETWORK_REC=
EIVE_UNICAST=C2=A0 =C2=A0|<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0GRUB_EFI_SIMPLE_NETWORK_RE=
CEIVE_BROADCAST |<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0GRUB_EFI_SIMPLE_NETWORK_RE=
CEIVE_PROMISCUOUS_MULTICAST;<br>
<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0efi_call_6 (net-&gt;receive_filters, net=
, filters, 0, 0, 0, NULL);<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+=C2=A0 =C2=A0 =C2=A0 filters &amp;=3D net-&gt;mode-&gt;receive_filter_mask=
;<br>
+=C2=A0 =C2=A0 =C2=A0 if (!(filters &amp; GRUB_EFI_SIMPLE_NETWORK_RECEIVE_P=
ROMISCUOUS_MULTICAST))<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0filters |=3D (net-&gt;mode-&gt;receive_filter_m=
ask &amp;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0GRUB_=
EFI_SIMPLE_NETWORK_RECEIVE_PROMISCUOUS);<br>
<br>
-=C2=A0 =C2=A0 =C2=A0 efi_call_4 (grub_efi_system_table-&gt;boot_services-&=
gt;close_protocol,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0dev-&gt;efi_=
net, &amp;net_io_guid,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_efi_ima=
ge_handle, dev-&gt;efi_handle);<br>
-=C2=A0 =C2=A0 =C2=A0 dev-&gt;efi_net =3D net;<br>
+=C2=A0 =C2=A0 =C2=A0 efi_call_6 (net-&gt;receive_filters, net, filters, 0,=
 0, 0, NULL);<br>
=C2=A0 =C2=A0 =C2=A0 }<br>
<br>
-=C2=A0 /* If it failed we just try to run as best as we can */<br>
=C2=A0 =C2=A0 return GRUB_ERR_NONE;<br>
=C2=A0 }<br>
<br>
@@ -278,12 +259,26 @@ grub_efinet_is_mac_device (struct grub_net_card *card=
)<br>
=C2=A0 =C2=A0 return 0;<br>
=C2=A0 }<br>
<br>
+static grub_efi_uint32_t<br>
+grub_snp_attributes (void)<br>
</blockquote>
<br>
Attributes? I&#39;d say<br>
<br>
use_snp ? GRUB_EFI_OPEN_PROTOCOL_BY_EXCLUSIVE :<br>
GRUB_EFI_OPEN_PROTOCOL_GET_PROTOCOL<br>
<br>
looks more readable.<br>
<br>
<blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1p=
x #ccc solid;padding-left:1ex">
+{<br>
+=C2=A0 /* Some firmware will completely screw up the transition to exclusi=
ve SNP,<br>
+=C2=A0 =C2=A0 =C2=A0doing things like not honoring receive filters or taki=
ng multiple seconds<br>
+=C2=A0 =C2=A0 =C2=A0to make the switch over.=C2=A0 So don&#39;t bother usi=
ng exclusive in this case.<br>
+=C2=A0 =C2=A0*/<br>
+=C2=A0 if (!grub_memcmp(grub_efi_system_table-&gt;firmware_vendor, &quot;A=
&quot;, 1) &amp;&amp;<br>
+=C2=A0 =C2=A0 =C2=A0 grub_efi_system_table-&gt;firmware_revision =3D=3D (g=
rub_efi_uint32_t)262798)<br>
</blockquote>
<br>
Well, I&#39;m not thrilled by this check ... at least we need to compare<br=
>
full firmware_vendor then.<br>
<br>
</blockquote>
<br>
That is the full firmware_vendor for our firmware.=C2=A0 I suppose I should=
 also do strlen(firmware_vendor) =3D=3D 1 &amp;&amp; memcmp() to make sure =
it doesn&#39;t just match something that starts with A, I can fix that up.<=
br>
<br>
<blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1p=
x #ccc solid;padding-left:1ex"><blockquote class=3D"gmail_quote" style=3D"m=
argin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
+=C2=A0 =C2=A0 return GRUB_EFI_OPEN_PROTOCOL_GET_PROTOCOL;<br>
+=C2=A0 return GRUB_EFI_OPEN_PROTOCOL_BY_EXCLUSIVE;<br>
+}<br>
+<br>
=C2=A0 static void<br>
=C2=A0 grub_efinet_findcards (void)<br>
=C2=A0 {<br>
=C2=A0 =C2=A0 grub_efi_uintn_t num_handles;<br>
=C2=A0 =C2=A0 grub_efi_handle_t *handles;<br>
=C2=A0 =C2=A0 grub_efi_handle_t *handle;<br>
+=C2=A0 grub_efi_uint32_t attributes;<br>
=C2=A0 =C2=A0 int i =3D 0;<br>
<br>
=C2=A0 =C2=A0 /* Find handles which support the disk io interface.=C2=A0 */=
<br>
@@ -291,6 +286,9 @@ grub_efinet_findcards (void)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A00, &amp;num_hand=
les);<br>
=C2=A0 =C2=A0 if (! handles)<br>
=C2=A0 =C2=A0 =C2=A0 return;<br>
+<br>
+=C2=A0 attributes =3D grub_snp_attributes();<br>
+<br>
=C2=A0 =C2=A0 for (handle =3D handles; num_handles--; handle++)<br>
=C2=A0 =C2=A0 =C2=A0 {<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_efi_simple_network_t *net;<br>
@@ -319,8 +317,7 @@ grub_efinet_findcards (void)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&amp;&amp; GRUB_EFI_DEVICE_PATH_SU=
BTYPE (parent) =3D=3D GRUB_EFI_MAC_ADDRESS_DEVICE_PATH_SUBTYPE)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0continue;<br>
<br>
-=C2=A0 =C2=A0 =C2=A0 net =3D grub_efi_open_protocol (*handle, &amp;net_io_=
guid,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0GRUB_EFI_OPEN_PROTOCOL_=
GET_PROTOCOL);<br>
+=C2=A0 =C2=A0 =C2=A0 net =3D grub_efi_open_protocol (*handle, &amp;net_io_=
guid, attributes);<br>
</blockquote>
<br>
No, we cannot open exclusively here, it will destroy autocnfiguration<br>
information we need later. You need to add conditional in open_card.<br>
</blockquote>
<br>
The autoconfig stuff still works later for me but I can change it back.=C2=
=A0 Thanks,<br>
<br>
Josef<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote></div>

--001a114435b07aa23505246d044b--

