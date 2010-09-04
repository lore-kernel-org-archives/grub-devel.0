Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OrvMC-0002PI-1t
	for mharc-grub-devel@gnu.org; Sat, 04 Sep 2010 12:12:44 -0400
Received: from [140.186.70.92] (port=43604 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OrvM5-0002Ic-9R
	for grub-devel@gnu.org; Sat, 04 Sep 2010 12:12:42 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <bvk.groups@gmail.com>) id 1OrvLz-0006pW-6y
	for grub-devel@gnu.org; Sat, 04 Sep 2010 12:12:32 -0400
Received: from mail-ey0-f169.google.com ([209.85.215.169]:41682)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <bvk.groups@gmail.com>) id 1OrvLy-0006pB-W6
	for grub-devel@gnu.org; Sat, 04 Sep 2010 12:12:31 -0400
Received: by eyh5 with SMTP id 5so1944886eyh.0
	for <grub-devel@gnu.org>; Sat, 04 Sep 2010 09:12:29 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:mime-version:received:in-reply-to
	:references:from:date:message-id:subject:to:content-type;
	bh=1uB2YxOALE3oPAH7AHNuYb6dHbirn8AweBa+ZUZNMNA=;
	b=uP1u9o3oSWSx28yX6gk803FwTXhlJdvqOJDtVEMgCc8dM2M3btFN++hGVwXMj2sdbS
	hab60JqTHlc3Sl+GuVl78v7kX3Wgp5LIGYkrklDxYLhL9Njdta4zhnjo6hR63duuX8hg
	19jNZGzuXqYu2VopPH2QSllZRZMDiCTZECqTA=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:content-type;
	b=tPQXzX42qE+1OEGUiO2zJkM2DWVHNCgYI6p/OVeMWQkRpx6RKYBgvwFQ47VrIhLRKV
	5oV/Tazm6FLBznzHWDSZVeczo+IBet5tEubWmJH6mtSN6zpOAJF5o4mGzyjs2XKqQiyB
	o4/M/KSdLyd/DPeb7VAQgwsdbj6Y//Jrf0GzU=
Received: by 10.213.20.141 with SMTP id f13mr657009ebb.68.1283616722225; Sat,
	04 Sep 2010 09:12:02 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.14.127.67 with HTTP; Sat, 4 Sep 2010 09:11:42 -0700 (PDT)
In-Reply-To: <20100902231537.GR21862@riva.ucam.org>
References: <AANLkTi=tm_KY=YuXFhzCOtxMg503Wb+fYyWGbwppgo_v@mail.gmail.com>
	<20100902231537.GR21862@riva.ucam.org>
From: BVK Chaitanya <bvk.groups@gmail.com>
Date: Sat, 4 Sep 2010 21:41:42 +0530
Message-ID: <AANLkTimyMSBBv4RqX_CufCeZiSKsmqPpwzdjCTMi8Xuf@mail.gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary=0015174c17b4c189cd048f714e0d
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Documentation update for recent GRUB script changes
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sat, 04 Sep 2010 16:12:42 -0000

--0015174c17b4c189cd048f714e0d
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

Updated patch with break, shift and continue commands documentation
copied as it is from BASH man page and with other suggestions is
attached.


On Fri, Sep 3, 2010 at 4:45 AM, Colin Watson <cjwatson@ubuntu.com> wrote:
> On Fri, Aug 20, 2010 at 04:18:14PM +0530, BVK Chaitanya wrote:
>> =A0The special variable name @samp{?} expands to the exit status of the =
most
>> -recently executed command.
>> +recently executed command. =A0When positional variable names are active=
, other
>> +special variable names @samp{@@}, @samp{*} and @samp{#} are defined and=
 they
>> +expand to all positional parameters with necessary quoting, positional
>> +parameters without any quoting, and positional parameter count respecti=
vely.
>
> So does this have different magic quoting properties from bash, then?
> In bash, $@ and $* have specially-defined expansions when they occur
> within double quotes. =A0If GRUB script is different then I think it woul=
d
> be worth spelling out the differences.
>

No, their behavior is completely similar to BASH semantics.




bvk.chaitanya

--0015174c17b4c189cd048f714e0d
Content-Type: text/x-diff; charset=US-ASCII; name="doc.patch"
Content-Disposition: attachment; filename="doc.patch"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_gdonxjm70

PT09IG1vZGlmaWVkIGZpbGUgJ2RvY3MvZ3J1Yi50ZXhpJwotLS0gZG9jcy9ncnViLnRleGkJMjAx
MC0wOS0wMSAwOToyOTozMCArMDAwMAorKysgZG9jcy9ncnViLnRleGkJMjAxMC0wOS0wNCAxNTo1
OToyNyArMDAwMApAQCAtMTIyNyw4ICsxMjI3LDEwIEBACiBUaGUgYmFja3NsYXNoIHJldGFpbnMg
aXRzIHNwZWNpYWwgbWVhbmluZyBvbmx5IHdoZW4gZm9sbG93ZWQgYnkgb25lIG9mIHRoZQogZm9s
bG93aW5nIGNoYXJhY3RlcnM6IEBzYW1weyR9LCBAc2FtcHsifSwgQHNhbXB7XH0sIG9yIG5ld2xp
bmUuICBBCiBiYWNrc2xhc2gtbmV3bGluZSBwYWlyIGlzIHRyZWF0ZWQgYXMgYSBsaW5lIGNvbnRp
bnVhdGlvbiAodGhhdCBpcywgaXQgaXMKLXJlbW92ZWQgZnJvbSB0aGUgaW5wdXQgc3RyZWFtIGFu
ZCBlZmZlY3RpdmVseSBpZ25vcmVkKS4gIEEgZG91YmxlIHF1b3RlIG1heQotYmUgcXVvdGVkIHdp
dGhpbiBkb3VibGUgcXVvdGVzIGJ5IHByZWNlZGluZyBpdCB3aXRoIGEgYmFja3NsYXNoLgorcmVt
b3ZlZCBmcm9tIHRoZSBpbnB1dCBzdHJlYW0gYW5kIGVmZmVjdGl2ZWx5IGlnbm9yZWRAZm9vdG5v
dGV7Q3VycmVudGx5IGEKK2JhY2tzbGFzaC1uZXdsaW5lIHBhaXIgd2l0aGluIGEgdmFyaWFibGUg
bmFtZSBpcyBub3QgaGFuZGxlZCBwcm9wZXJseSwgc28KK3VzZSB0aGlzIGZlYXR1cmUgd2l0aCBz
b21lIGNhcmUufS4pLiAgQSBkb3VibGUgcXVvdGUgbWF5IGJlIHF1b3RlZCB3aXRoaW4KK2RvdWJs
ZSBxdW90ZXMgYnkgcHJlY2VkaW5nIGl0IHdpdGggYSBiYWNrc2xhc2guCiAKIEBoZWFkaW5nIFZh
cmlhYmxlIGV4cGFuc2lvbgogCkBAIC0xMjQwLDExICsxMjQyLDE1IEBACiBOb3JtYWwgdmFyaWFi
bGUgbmFtZXMgYmVnaW4gd2l0aCBhbiBhbHBoYWJldGljIGNoYXJhY3RlciwgZm9sbG93ZWQgYnkg
emVybwogb3IgbW9yZSBhbHBoYW51bWVyaWMgY2hhcmFjdGVycy4KIAotUG9zaXRpb25hbCB2YXJp
YWJsZSBuYW1lcyBjb25zaXN0IG9mIG9uZSBvciBtb3JlIGRpZ2l0cy4gIFRoZXNlIGFyZSByZXNl
cnZlZAotZm9yIGZ1dHVyZSBleHBhbnNpb24uCitQb3NpdGlvbmFsIHZhcmlhYmxlIG5hbWVzIGNv
bnNpc3Qgb2Ygb25lIG9yIG1vcmUgZGlnaXRzLiAgVGhleSByZXByZXNlbnQKK3BhcmFtZXRlcnMg
cGFzc2VkIHRvIGZ1bmN0aW9uIGNhbGxzLCB3aXRoIEBzYW1weyQxfSByZXByZXNlbnRpbmcgdGhl
IGZpcnN0CitwYXJhbWV0ZXIsIGFuZCBzbyBvbi4KIAogVGhlIHNwZWNpYWwgdmFyaWFibGUgbmFt
ZSBAc2FtcHs/fSBleHBhbmRzIHRvIHRoZSBleGl0IHN0YXR1cyBvZiB0aGUgbW9zdAotcmVjZW50
bHkgZXhlY3V0ZWQgY29tbWFuZC4KK3JlY2VudGx5IGV4ZWN1dGVkIGNvbW1hbmQuICBXaGVuIHBv
c2l0aW9uYWwgdmFyaWFibGUgbmFtZXMgYXJlIGFjdGl2ZSwgb3RoZXIKK3NwZWNpYWwgdmFyaWFi
bGUgbmFtZXMgQHNhbXB7QEB9LCBAc2FtcHsqfSBhbmQgQHNhbXB7I30gYXJlIGRlZmluZWQgYW5k
IHRoZXkKK2V4cGFuZCB0byBhbGwgcG9zaXRpb25hbCBwYXJhbWV0ZXJzIHdpdGggbmVjZXNzYXJ5
IHF1b3RpbmcsIHBvc2l0aW9uYWwKK3BhcmFtZXRlcnMgd2l0aG91dCBhbnkgcXVvdGluZywgYW5k
IHBvc2l0aW9uYWwgcGFyYW1ldGVyIGNvdW50IHJlc3BlY3RpdmVseS4KIAogQGhlYWRpbmcgQ29t
bWVudHMKIApAQCAtMTMwNSw2ICsxMzExLDM4IEBACiBAeHJlZnttZW51ZW50cnl9LgogQGVuZCB0
YWJsZQogCitAaGVhZGluZyBCdWlsdC1pbiBDb21tYW5kcworCitTb21lIGJ1aWx0LWluIGNvbW1h
bmRzIGFyZSBhbHNvIHByb3ZpZGVkIGJ5IEdSVUIgc2NyaXB0IHRvIGhlbHAgc2NyaXB0Cit3cml0
ZXJzIHBlcmZvcm0gYWN0aW9ucyB0aGF0IGFyZSBvdGhlcndpc2Ugbm90IHBvc3NpYmxlLiAgRm9y
IGV4YW1wbGUsIHRoZXNlCitpbmNsdWRlIGNvbW1hbmRzIHRvIGp1bXAgb3V0IG9mIGEgbG9vcCB3
aXRob3V0IGZ1bGx5IGNvbXBsZXRpbmcgaXQsIGV0Yy4KKworQHRhYmxlIEBhc2lzCitAaXRlbSBi
cmVhayBbQGNvZGV7bn1dCitFeGl0IGZyb20gd2l0aGluIGEgQGNvZGV7Zm9yfSwgQGNvZGV7d2hp
bGV9LCBvciBAY29kZXt1bnRpbH0gbG9vcC4gIElmCitAY29kZXtufSBpcyBzcGVjaWZpZWQsIGJy
ZWFrIEBjb2Rle259IGxldmVscy4gIEBjb2Rle259IG11c3QgYmUgZ3JlYXRlciB0aGFuCitvciBl
cXVhbCB0byAxLiAgSWYgQGNvZGV7bn0gaXMgZ3JlYXRlciB0aGFuIHRoZSBudW1iZXIgb2YgZW5j
bG9zaW5nIGxvb3BzLAorYWxsIGVuY2xvc2luZyBsb29wcyBhcmUgZXhpdGVkLiAgVGhlIHJldHVy
biB2YWx1ZSBpcyAwIHVubGVzcyBAY29kZXtufSBpcworbm90IGdyZWF0ZXIgdGhhbiBvciBlcXVh
bCB0byAxLgorCitAaXRlbSBjb250aW51ZSBbQGNvZGV7bn1dCitSZXN1bWUgdGhlIG5leHQgaXRl
cmF0aW9uIG9mIHRoZSBlbmNsb3NpbmcgQGNvZGV7Zm9yfSwgQGNvZGV7d2hpbGV9IG9yCitAY29k
ZXt1bnRpbH0gbG9vcC4gIElmIEBjb2Rle259IGlzIHNwZWNpZmllZCwgcmVzdW1lIGF0IHRoZSBA
Y29kZXtufXRoCitlbmNsb3NpbmcgbG9vcC4gIEBjb2Rle259IG11c3QgYmUgZ3JlYXRlciB0aGFu
IG9yIGVxdWFsIHRvIDEuICBJZiBAY29kZXtufQoraXMgZ3JlYXRlciB0aGFuIHRoZSBudW1iZXIg
b2YgZW5jbG9zaW5nIGxvb3BzLCB0aGUgbGFzdCBlbmNsb3NpbmcgbG9vcCAodGhlCitgYHRvcC1s
ZXZlbCcnIGxvb3ApIGlzIHJlc3VtZWQuICBUaGUgcmV0dXJuIHZhbHVlIGlzIDAgdW5sZXNzIEBj
b2Rle259IGlzCitub3QgZ3JlYXRlciB0aGFuIG9yIGVxdWFsIHRvIDEuCisKK0BpdGVtIHNoaWZ0
IFtAY29kZXtufV0KK1RoZSBwb3NpdGlvbmFsIHBhcmFtZXRlcnMgZnJvbSBAY29kZXtufSsxIC4u
LiBhcmUgcmVuYW1lZCB0byBAY29kZXskMX0uLi4gLgorUGFyYW1ldGVycyByZXByZXNlbnRlZCBi
eSB0aGUgbnVtYmVycyBAY29kZXskI30gZG93biB0byBAY29kZXskI30tQGNvZGV7bn0rMQorYXJl
IHVuc2V0LiAgQGNvZGV7bn0gbXVzdCBiZSBhIG5vbi1uZWdhdGl2ZSBudW1iZXIgbGVzcyB0aGFu
IG9yIGVxdWFsIHRvCitAY29kZXskI30uICBJZiBAY29kZXtufSBpcyAwLCBubyBwYXJhbWV0ZXJz
IGFyZSBjaGFuZ2VkLiAgSWYgQGNvZGV7bn0gaXMgbm90CitnaXZlbiwgaXQgaXMgYXNzdW1lZCB0
byBiZSAxLiAgSWYgQGNvZGV7bn0gaXMgZ3JlYXRlciB0aGFuIEBjb2RleyQjfSwgdGhlCitwb3Np
dGlvbmFsIHBhcmFtZXRlcnMgYXJlIG5vdCBjaGFuZ2VkLiAgVGhlIHJldHVybiBzdGF0dXMgaXMg
Z3JlYXRlciB0aGFuCit6ZXJvIGlmIEBjb2Rle259IGlzIGdyZWF0ZXIgdGhhbiBAY29kZXskI30g
b3IgbGVzcyB0aGFuIHplcm87IG90aGVyd2lzZSAwLgorCitAZW5kIHRhYmxlCiAKIEBub2RlIEVt
YmVkZGVkIGNvbmZpZ3VyYXRpb24KIEBzZWN0aW9uIEVtYmVkZGluZyBhIGNvbmZpZ3VyYXRpb24g
ZmlsZSBpbnRvIEdSVUIKCg==
--0015174c17b4c189cd048f714e0d--

