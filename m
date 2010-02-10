Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NfAEA-00013m-3X
	for mharc-grub-devel@gnu.org; Wed, 10 Feb 2010 05:55:26 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NfAE7-000135-FX
	for grub-devel@gnu.org; Wed, 10 Feb 2010 05:55:23 -0500
Received: from [199.232.76.173] (port=39534 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NfAE6-00012m-Ky
	for grub-devel@gnu.org; Wed, 10 Feb 2010 05:55:22 -0500
Received: from Debian-exim by monty-python.gnu.org with spam-scanned (Exim
	4.60) (envelope-from <bvk.groups@gmail.com>) id 1NfAE5-0005sP-NW
	for grub-devel@gnu.org; Wed, 10 Feb 2010 05:55:22 -0500
Received: from mail-vw0-f41.google.com ([209.85.212.41]:54670)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bvk.groups@gmail.com>) id 1NfAE5-0005rp-Bl
	for grub-devel@gnu.org; Wed, 10 Feb 2010 05:55:21 -0500
Received: by vws4 with SMTP id 4so1649280vws.0
	for <grub-devel@gnu.org>; Wed, 10 Feb 2010 02:55:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:content-type;
	bh=ci2qKR3o9dudvah/LVzBTkHKNvhseeARXiIc4JqAIZk=;
	b=PztFApBEgFHWN1wgSTjdIip8chSwD8LRFCSgUq5F0lvlqW1B1LcrjD5iDOmqCaQe71
	Xo0ueCK4TTB1L4F+Y2n1NxPBAFX4mS/Q8ZHwDtDYUqyYIQIWb1JtcoP4Ej3N6J+6YJEf
	GqFAI+3o46O/fnguaSIQ2aLQvIKmJHZ5c1tI4=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	b=ZYTdEtbe3jnvkiPx+MGmaruVt9sX8l6ThYcZtv20boQF20VVGsZEJCBy1JY7VH6+1a
	WQTMdsfwFi5JEeuH9xqns4pRY4LaxGIWt2HJNf2DG7WXKkOVbYmhZZ8QuVE9916q27NZ
	KcfYb9d/1zjbBEzflEBytoe+r9jgpq6jTl1F4=
MIME-Version: 1.0
Received: by 10.220.127.97 with SMTP id f33mr1498273vcs.167.1265799319285; 
	Wed, 10 Feb 2010 02:55:19 -0800 (PST)
Date: Wed, 10 Feb 2010 16:25:19 +0530
Message-ID: <d019d53c1002100255mfacbfe8t123dfe169155f6ca@mail.gmail.com>
From: BVK Chaitanya <bvk.groups@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary=0016369c8deec86fd0047f3cdeb9
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: [PATCH] Fix for eating last char in menuentry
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
X-List-Received-Date: Wed, 10 Feb 2010 10:55:23 -0000

--0016369c8deec86fd0047f3cdeb9
Content-Type: text/plain; charset=ISO-8859-1

This patch adds fix for eating-last-char error in menuentry handling
in experimental branch.



-- 
bvk.chaitanya

--0016369c8deec86fd0047f3cdeb9
Content-Type: text/plain; charset=US-ASCII; name="fix-menuentry-last-char.patch.txt"
Content-Disposition: attachment; 
	filename="fix-menuentry-last-char.patch.txt"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_g5i06o540

IyBCYXphYXIgbWVyZ2UgZGlyZWN0aXZlIGZvcm1hdCAyIChCYXphYXIgMC45MCkKIyByZXZpc2lv
bl9pZDogYnZrLmdyb3Vwc0BnbWFpbC5jb20tMjAxMDAyMTAwNDAxMDAteTJwbHpwNHVxYWxkOHo3
dAojIHRhcmdldF9icmFuY2g6IGZpbGU6Ly8vaG9tZS9idmsvV29yay9ncnViMi9leHBlcmltZW50
YWwvCiMgdGVzdGFtZW50X3NoYTE6IDVkMGIwMGI2MmFiYjM5ODUzZDk0OTM4OWI5YWNkNTNhNjlh
ZTFkOWMKIyB0aW1lc3RhbXA6IDIwMTAtMDItMTAgMDk6MzI6MzQgKzA1MzAKIyBiYXNlX3Jldmlz
aW9uX2lkOiBwaGNvZGVyQGdtYWlsLmNvbS0yMDEwMDIxMDAxMjEwMC0zeTltdXNwb29uZDliZGM1
CiMgCiMgQmVnaW4gcGF0Y2gKPT09IG1vZGlmaWVkIGZpbGUgJ0NoYW5nZUxvZy5sZXhlci1yZXdy
aXRlJwotLS0gQ2hhbmdlTG9nLmxleGVyLXJld3JpdGUJMjAxMC0wMS0yNSAxNjozMToxNCArMDAw
MAorKysgQ2hhbmdlTG9nLmxleGVyLXJld3JpdGUJMjAxMC0wMi0xMCAwNDowMTowMCArMDAwMApA
QCAtMSwzICsxLDggQEAKKzIwMTAtMDItMTAgIEJWSyBDaGFpdGFueWEgIDxidmsuZ3JvdXBzQGdt
YWlsLmNvbT4KKworCSogc2NyaXB0L2xleGVyLmMgKGdydWJfc2NyaXB0X2xleGVyX3JlY29yZF9z
dG9wKTogRml4IG9mZi1ieS1vbmUKKwlidWcuCisKIDIwMTAtMDEtMjUgIEJWSyBDaGFpdGFueWEg
IDxidmsuZ3JvdXBzQGdtYWlsLmNvbT4KIAogCSogc2NyaXB0L3l5bGV4Lmw6IEFjY2VwdCBwYXJl
bnRoZXNpcyBhcyBwYXJ0IG9mIHdvcmQuCgo9PT0gbW9kaWZpZWQgZmlsZSAnc2NyaXB0L2xleGVy
LmMnCi0tLSBzY3JpcHQvbGV4ZXIuYwkyMDEwLTAxLTIzIDA0OjQ0OjMyICswMDAwCisrKyBzY3Jp
cHQvbGV4ZXIuYwkyMDEwLTAyLTEwIDA0OjAxOjAwICswMDAwCkBAIC03Niw3ICs3Niw3IEBACiAg
ICAgd2hpbGUgKCplbmQgJiYgZ3J1Yl9pc3NwYWNlICgqZW5kKSkgZW5kLS07CiAgICAgaWYgKCpl
bmQgPT0gJ30nKSBlbmQtLTsKICAgICB3aGlsZSAoKmVuZCAmJiBncnViX2lzc3BhY2UgKCplbmQp
KSBlbmQtLTsKLSAgICAqZW5kID0gJ1wwJzsKKyAgICBlbmRbMV0gPSAnXDAnOwogCiAgICAgcmV0
dXJuIHN0YXJ0OwogICB9CgojIEJlZ2luIGJ1bmRsZQpJeUJDWVhwaFlYSWdjbVYyYVhOcGIyNGdZ
blZ1Wkd4bElIWTBDaU1LUWxwb09URkJXU1pUV1N5eDllY0FBZ3RmZ0VBd1VQUC8vMXNNCmxRNi8v
Ly93VUFSTkZ0bUU5eWd0RWdrb1JNUnRBalU4RlBLYWFZaU1UOVVOQm96Sk5BU2lqSm8wMVAxSmtt
eW1ob0QxR2dBQUFBQ1MKSUpwTUpvYVVlbXArcWVvMlVQVTBEUWJVME1obW9PWUFDWk1BQ1lUQk1J
WUFqQUFrbE1neXArcWVwNmFhVEp0VFEwQU5CNmdBQUJ6bAo4c0piSUhGelBQa2JObGxkam5NVnpk
a3NxUkVYM05jWHh0ZFVtK0xzczd0ZzVGaGhqODhnMVJtV3Zvd25DRFFaNHZkYjF2N1RmOXNsCjI4
emwrOU9JNyt3d3dJNHNDckN2S1czbyt2UmNSWTRBNWdpQ3hhdVhHRC9FMGJ6STVvV2hWcS9SY3lP
ZFE5bDNxNkV2YnBBOVdEZzUKcExJRkFxeDhWNU1ucTNCa1NCbm94NlE3ZTVDQ2RjVEJzZ0RFbEVs
RG0xSTBEQU5jVU9wZzZjbzVScUVYOGgvVm1zU2F5ajlOSzB3RApKa2tVREdnaWw1anFGMDVralRU
ZFJUVVZvbEN6UHB6c1dUb3gzd1ZMQWgzUzZYSHZ4cnpwNnE1aVllY3FDNGdOWkZxa3hPdmJpVzdH
Cm5TdkJpU3FMbE5JMGxwQlpMZStRM1J1bXVqU3lrbGpaRFhYaUJPREs1eS9SRTBscG1qQXJ3clZ6
bEpFVzhOS2VJVmdNRXlCWHVhVWMKSVlUMlo5bzRXcUx0S1JucVdLVzNUMTdZRUwxZE1yWE9ySldG
Wkw3MURXbGFTY2pwR1doRmhRc3pyVlZxbVlKaTRpVTJGNXEyRS9UTApWYVgxWnB4WkpoTUtaYUti
M3dhZEcyYnJnZ3hmaW5JQXpPVXJ0RktuUU1IakQzeWN4UWp3SnlLWVprMFJUSWNHRk01a3JrWjVO
QkZaCklHY2svUnRwandQbmZxcXZzaXNKTFpPZWhuME9wT0UwOUdrcUlxazNMWWNFM1ZYa3RmdUdJ
UWM2ZlIyajh6aW1FV1ZETU16V2UvdmMKcmw0Umo0a1krUFp6ZW5Fc3V0bGRkSW1aRFcyNGRMd2p2
a1NjVEdpODV0MHBKYXFEcWRwSzloR0tTZWVBSERXVmFJUWFkcmRTWHhrVgp1dldkM0JVMDd2c3c0
R1NZTjVuRFBQdUV4WkdTSGozblFRamlmcUlpL0NpbWJUQmNwa2xWTGltRk5qbjFteS9uanNCVUZr
MmNCazlECmFPbzRGajEzRStxUmo5VnZLVW5VampyWVo5Sk41TnNncW5Ia05IRTNuWkk5bzNVOFlq
UEcrK2N1by9HT09tK3RrVVJaVFJ1WmI2Tk4KSnlrWDNYQWFGcFNpcTU3VTdXdzQ3ZHNaSUJnQklo
M1NkWmcyb2hWWjMybUczQWpXNHlvWGNjRFlkaHRhTk1JMUx2ME1ReGV5UzdRWAp0NHFxeG1RdjRt
a3pNbE84b1JrWDRNd0hGUGY1SVpEdVZhU3dGSEFUbm1pV0t1K2lEWWlkY0VQRzd2ZWMwRytud0xk
SUpuTHR5STBwCkxNRUVRbUNpc0ROUUxjd3dab3VLTWZCVEUyMUxjQTRJVjdId1NXeFdHNlcydzIw
bkZjVklpaW9sQkVGZGE2aEZtSU5PSnpBTXBqUG0KVW9IN0VlQVVvaW8wZEZpaHZzTWlyV1hPcDNx
RkFMMkpyWUFSdFlZSEo4eTVBTkNqbGV3S3hZbHFWbzhDdFJ1eUN4TUp5TUcyNXdKWAoycUJyZnhH
ck1uUlVuNHFyd1VsUUdkcGpFZ1Q2dDF0ZE1zNWV4RTFvWXJPTEdLcHFhVlNPcHNpVExQbjN3ZzBZ
RU9zSlhKNTI0QnR4CldiSFhjV0N1WHJaUllMdmxPKzZjdjB6eEJVZ2JxdE1wVXNxSUF1Nm9jdGRN
aFZsWlJncHBtTHk4Q0NpWitJcUF5U1Vzb0grTHVTS2MKS0VnV1dQcnpnQT09Cg==
--0016369c8deec86fd0047f3cdeb9--


