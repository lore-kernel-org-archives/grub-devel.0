Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N7Q0O-0002xa-SZ
	for mharc-grub-devel@gnu.org; Mon, 09 Nov 2009 03:53:44 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N7Q0N-0002xN-Uo
	for grub-devel@gnu.org; Mon, 09 Nov 2009 03:53:44 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N7Q0J-0002wo-E8
	for grub-devel@gnu.org; Mon, 09 Nov 2009 03:53:43 -0500
Received: from [199.232.76.173] (port=48702 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N7Q0J-0002wl-B7
	for grub-devel@gnu.org; Mon, 09 Nov 2009 03:53:39 -0500
Received: from mail-px0-f189.google.com ([209.85.216.189]:60470)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1N7Q0I-0005Av-Tn
	for grub-devel@gnu.org; Mon, 09 Nov 2009 03:53:39 -0500
Received: by pxi27 with SMTP id 27so910994pxi.25
	for <grub-devel@gnu.org>; Mon, 09 Nov 2009 00:53:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=cx7ex500swkqkXzpaD06XXd77A5qFgvUegeeEnV0zWw=;
	b=TMt2O7VmjkdqpJ0urEdfv2sODgD5Eu6OHFakIYrkx2BfovXgzARNRYnLpznppqaPEE
	H15/6dn+jmYwAhzEV6poDFBD9BvKCNv0n83+evZgxDSJ1YVJXK7iKuMw6/QUoqnaek4l
	mQUoWqDc01zMCTbRfOExCDsvIFODbY4ObHbVI=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=R9apRkkNXXutCx/n8+nVipR0YaP7JLq5Yodsd43W5eQ5G2BmkhNzItpOzUwbPWY2R7
	q/oB5H0TI+yxG4OWGF1rKaOezlySAFh6ee1B7JbCY1PzLRzhWFWCbaq3F8vmS/ABISdG
	SY7HjOeo+oKGEZz5BTyrvjq7cVttcOgaaskYE=
MIME-Version: 1.0
Received: by 10.140.162.8 with SMTP id k8mr404779rve.82.1257756817813; Mon, 09 
	Nov 2009 00:53:37 -0800 (PST)
In-Reply-To: <4AF7D5A3.3050600@gmail.com>
References: <4AF6E563.9070208@gmail.com>
	<ca0f59980911081232i73914bax5c275dbf8a543b14@mail.gmail.com>
	<4AF72DCE.0@gmail.com>
	<ca0f59980911090026l64ce1cbej864920160430e40c@mail.gmail.com>
	<4AF7D5A3.3050600@gmail.com>
Date: Mon, 9 Nov 2009 16:53:37 +0800
Message-ID: <ca0f59980911090053q46744172g58f2d69d354dfcd8@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: bzr is online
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
X-List-Received-Date: Mon, 09 Nov 2009 08:53:44 -0000

On Mon, Nov 9, 2009 at 4:41 PM, Vladimir 'phcoder' Serbinenko
<phcoder@gmail.com> wrote:
> Bean wrote:
>> On Mon, Nov 9, 2009 at 4:45 AM, Vladimir 'phcoder' Serbinenko
>> <phcoder@gmail.com> wrote:
>>
>>> Bean wrote:
>>>
>>>> On Sun, Nov 8, 2009 at 11:36 PM, Vladimir 'phcoder' Serbinenko
>>>> <phcoder@gmail.com> wrote:
>>>>
>>>>
>>>>> Hello, all. As you may have heard or noticed we had a data corruption=
 in
>>>>> bzr repository. We couldn't find for sure what caused it but we could
>>>>> recover it, Robert Millan is running regular backups. But please be
>>>>> careful in the future.
>>>>> 1) Don't use bzr-svn. The IDs won't match anyway so it's useless. I
>>>>> removed bzr-svn altogether
>>>>> 2) Don't use bzr+ssh. Old daemon on savannah is one of possible vecto=
rs.
>>>>> --2a format should block it but don't even try please. Use
>>>>> sftp://bzr.savannah.gnu.org/srv/bzr/grub/
>>>>> <sftp://bzr.savannah.gnu.org/srv/bzr/grub/trunk/grub>
>>>>> 3) Take precautions when handling your current branches. As the IDs
>>>>> don't match the bzr trunk you need to migrate it anyway. If you have
>>>>> small number of branches and history isn't important just create a pa=
tch
>>>>> and apply it to new bzr branch of current trunk. If you have large
>>>>> number of branches or no local copy contact me privately.
>>>>> 4) Regularly run "bzr check" on your repository
>>>>> 5) Sign your commits. For this add
>>>>> create_signatures =3D always
>>>>> to your bazaar.conf
>>>>> This has double use: security and integrity.
>>>>>
>>>>> Currentyl we haven't set up syncronisation between bzr and svn. Wait
>>>>> further instructions before comitting to mainstream
>>>>>
>>>>>
>>>> Hi,
>>>>
>>>> I just sync my branch with main bzr repo, and find similar issue. It
>>>> seems the bzr diff =A0has bug that could cause problem with renames, f=
or
>>>> example, don't use this:
>>>>
>>>> old branch:
>>>> bzr diff > aa.diff
>>>>
>>>> new branch:
>>>> bzr patch aa.diff
>>>>
>>>> The renamed file could get lost in the process. The only reliable way
>>>> to apply patch is to export the whole tree from old branch, and add
>>>> them in the new branch.
>>>>
>>>>
>>>>
>>> I don't know what exactly do you mean but the concern is safety: your
>>> approach may result in corruption to be transfered to new repo
>>>
>>
>> Hi,
>>
>> It's very easy to verify, for example, run these commands:
>>
>> bzr mv COPYING COPYING1
>> bzr diff > aa.diff
>>
>> Output:
>> =3D=3D=3D renamed file 'COPYING' =3D> 'COPYING1'
>>
>> This is obviously wrong, as neither "patch" nor "bzr patch" recognize
>> this format, so if you apply it with:
>>
>> bzr patch aa.diff
>>
>> Nothing happens. Therefore, 'bzr diff' is useless to create patch file
>> containing renames.
>>
>> BTW, my bzr version is 2.0.2
>>
>>
> I understood this part but haven't understood what do you propose as an
> alternative.
> (BTW feel free to report this issue to bzr mainstream)

Hi,

I use the following method to apply patches:

find a common parent for old and new branch.
move one revision up in old branch,
remove all files expect .bzr in new branch, then copy files from old branch=
.
use bzr commit to commit in new branch, the move new branch up one
revision, and it has an identical tree as old branch.
repeat the steps until all revision is synced,

--=20
Bean

My repository: https://launchpad.net/burg
Document: https://help.ubuntu.com/community/Burg


